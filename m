From: "guttermonk" <guttermonk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cron does not execute /etc/crontab
Date: Sun, 06 Oct 2024 15:59:15 +0000
Message-ID: <15373.c2395488808@nixpkgs.nixlore.dev>
In-Reply-To: <15373@nixpkgs.nixlore.dev>
References: <15373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15373#issuecomment-2395488808
X-GitHub-Login: guttermonk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on everything above, shouldn't one of these cron jobs work?

configuration.nix:
```
    cron = {
      enable = true;
      systemCronJobs = [
        "*/5 * * * * guttermonk . /etc/profile; ${pkgs.bash}/bin/bash /home/guttermonk/Programs/hyprpaper-switcher.sh"
        "*/5 * * * * guttermonk . /etc/profile; bash /home/guttermonk/Programs/hyprpaper-switcher.sh"
      ];
    };
```
hyprpaper-switcher.sh:
```
#!/usr/bin/env bash

directory=~/.config/wallpapers
monitor=`hyprctl monitors | grep Monitor | awk '{print $2}'`

if [ -d "$directory" ]; then
    random_background=$(ls $directory/* | shuf -n 1)

    hyprctl hyprpaper unload all
    hyprctl hyprpaper preload $random_background
    hyprctl hyprpaper wallpaper "$monitor, $random_background"

fi
```
Adding `"*/5 * * * *      root    date >> /tmp/cron.log"` works as expected, so I don't think this is an issue with cron. Do I have to do anything special for the commands used in the script (like you do with systemd services) when running a script through cron?
