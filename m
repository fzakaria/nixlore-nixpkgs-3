From: "zeorin" <zeorin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xrandrHeads doesnt seem to work (maybe nvidia related)
Date: Mon, 14 Nov 2022 10:48:30 +0000
Message-ID: <72250.c1313467025@nixpkgs.nixlore.dev>
In-Reply-To: <72250@nixpkgs.nixlore.dev>
References: <72250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72250#issuecomment-1313467025
X-GitHub-Login: zeorin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm working around this as follows for the time being:

```nix
{
  displayManager.setupCommands = "${pkgs.xorg.xrandr}/bin/xrandr --output HDMI-0 --auto --output DP-1 --auto --right-of HDMI-0 --primary";
}
```
From https://github.com/NixOS/nixpkgs/issues/30796#issuecomment-675866888, which might be the same underlying issue.
