From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No archive context menu after installing thunar-archive-plugin
Date: Wed, 23 Oct 2019 08:09:50 +0000
Message-ID: <66735.c545323747@nixpkgs.nixlore.dev>
In-Reply-To: <66735@nixpkgs.nixlore.dev>
References: <66735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66735#issuecomment-545323747
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still no context menu in 20.03pre196836.1c40ee6fc44. For reference, the xserver configuration contains this section:

```nix
      desktopManager.xfce = {
        enable = true;
        noDesktop = true;
        thunarPlugins = with pkgs; [
          xfce.thunar-archive-plugin
          xfce.thunar_volman
        ];
      };
```
