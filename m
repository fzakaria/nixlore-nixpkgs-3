From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME 3 does not start with SDDM
Date: Sat, 29 Sep 2018 17:40:19 +0000
Message-ID: <24298.c425662780@nixpkgs.nixlore.dev>
In-Reply-To: <24298@nixpkgs.nixlore.dev>
References: <24298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24298#issuecomment-425662780
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, currently, on NixOS 18.09, I cannot even enable both SDDM display manager and GNOME3 desktop manager, apparently because enabling GNOME3 automatically enables GDM, which conflicts with SDDM:
```console
# nixos-rebuild boot
building Nix...
building the system configuration...
error: The unique option `services.xserver.displayManager.job.execCmd' is defined multiple times, in `/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/services/x11/display-managers/sddm.nix' and `/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/services/x11/display-managers/gdm.nix'.
(use '--show-trace' to show detailed location information)
```
