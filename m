From: "demin-dmitriy" <demin-dmitriy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation on XFCE panel plugins
Date: Sun, 18 Sep 2016 16:15:11 +0000
Message-ID: <18724.c247856867@nixpkgs.nixlore.dev>
In-Reply-To: <18724@nixpkgs.nixlore.dev>
References: <18724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18724#issuecomment-247856867
X-GitHub-Login: demin-dmitriy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll write it how I remember. xfce doesn't update often so I think everything is the same as it was a year ago.

There are just two tricky things about xfce panel plugins in NixOS.
1. `xfce4-panel` wasn't developed with nixos-like systems in mind so it looks for plugins only `/run/current-system/sw/lib/xfce4/panel/plugins/` directory. It means that all panel plugins must be installed system-wide (`nix-env` won't work).
2. Currently only `xfce4-pulseaudio-plugin` requires gtk3. To make xfce4panel with gtk3 support boot by default, you need to override `xfce.xfce4panel` package to `xfce.xfce4panel_gtk3` in your config.
   Something like
   
   ```
   nixpkgs.config.packageOverrides = pkgs: {xfce = pkgs.xfce // { xfce4panel = pkgs.xfce.xfce4panel_gtk3; };
   ```
   
   should do the trick. All other plugins don't need this though.

Other than that it's all straightforward: after installing package you just add plugins to panel using menu.
