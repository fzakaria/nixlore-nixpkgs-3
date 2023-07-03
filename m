From: "jlbribeiro" <jlbribeiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networkmanagerapplet doesn't find icons as user package
Date: Mon, 03 Jul 2023 17:05:00 +0000
Message-ID: <32730.c1618895817@nixpkgs.nixlore.dev>
In-Reply-To: <32730@nixpkgs.nixlore.dev>
References: <32730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32730#issuecomment-1618895817
X-GitHub-Login: jlbribeiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case someone stumbles upon this issue in 2023:
I was also missing the icon on my `waybar`'s applet tray, when enabling `nm-applet` via `services.network-manager-applet.enable = true;` (in `home-manager`). Installed icon themes, etc., and that didn't solve it.

Installing `pkgs.networkmanagerapplet` (also in `home-manager`), in addition to enabling the service, made the icon appear correctly; I'm unsure why (I'm very new to NixOS, but I was under the impression that enabling the service was [installing the same package implicitly](https://github.com/nix-community/home-manager/blob/8c66b46a86afa21763766ef97d7c8be5f3954e2b/modules/services/network-manager-applet.nix#L36)), and whether this is the right approach.
