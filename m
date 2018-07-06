From: "SagnikSRHUSE" <SagnikSRHUSE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Discord autostart issue
Date: Fri, 06 Jul 2018 09:36:13 +0000
Message-ID: <43109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43109
X-GitHub-Login: SagnikSRHUSE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is an option within Discord:
![screenshot_20180706_150224](https://user-images.githubusercontent.com/16162562/42371623-9d35423e-812d-11e8-8c89-8660757ab92f.png)

It is unticked now, but when it's ticked, it created a discord-stable.desktop file in /home/user/.config/autostart/

```[Desktop Entry]
Type=Application
Exec=/nix/store/v3ikh3higgz5ynia5l3a7srx6g2zqr1y-discord-0.0.5/opt/discord/.Discord-wrapped
Hidden=false
NoDisplay=false
Name=.Discord-wrapped
Icon=/nix/store/v3ikh3higgz5ynia5l3a7srx6g2zqr1y-discord-0.0.5/opt/discord/discord.png
Comment=Text and voice chat for gamers.
X-GNOME-Autostart-enabled=true
```
However, this does NOT work as intended, i.e., to boot Discord on system boot. Also, you can't run Discord by clicking on the concerned .desktop file.


But the autostart option in KDE works perfectly with Discord, except that it displays an error as referenced in #43108

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43109
