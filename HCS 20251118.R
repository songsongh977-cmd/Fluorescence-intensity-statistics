setwd("C:/users/17142/desktop/Wnt/生信分析/HCS 1202")
library(dplyr)
library(ggplot2)
df <- read.csv("RNA_GFP.csv")
df$time <- factor(df$time)
color_map <- c("19 dpf" = "red", "25 dpf" = "#EDCB43", "33 dpf" = "#41D107", "45 dpf" = "darkblue","60 dpf"="#3B82F6")
ggplot(df, aes(x = Feret, y = Mean, color = time)) +
  geom_point(size = 2, alpha = 0.7) +
  geom_smooth(aes(group = 1), method = "loess", color = "black", se = FALSE, linewidth = 1.5) +
  scale_color_manual(values = color_map) +
  scale_x_continuous(breaks = seq(0, 100, by = 10), limits = c(0, 100),expand = c(0, NA),  name = "Diameter (µm)") +
  scale_y_continuous(breaks = seq(10, 70, by = 10),
                     limits = c(0, 70),
                     expand = c(0, NA),
                     name = expression(atop(italic("gfp") ~ " mRNA expression level", "(arbitrary unit)"))
  ) +
  labs(color = "") +
  theme_classic(base_size = 14) +
  theme(
    plot.title = element_text(hjust = 0.5, face = "bold"),
    legend.position = "right",
    axis.text.x = element_text(family = "Times New Roman",size = 20),  # 横坐标字体大小
    axis.text.y = element_text(family = "Times New Roman",size = 25),  # 纵坐标字体大小
    axis.title.x = element_text(family = "Times New Roman",size = 25),
    axis.title.y = element_text(family = "Times New Roman",size = 25),
    axis.line = element_line(size = 1.5),   # 控制坐标轴主线粗细
    axis.ticks = element_line(size = 1.5),  # 控制坐标轴刻度线粗细
    legend.text = element_text(family = "Times New Roman",size = 25, face = "bold"))+
  guides(color = guide_legend(override.aes = list(size = 4)))