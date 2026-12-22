From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/jay: init modules and add myself as maintainers list
Date: Tue, 22 Dec 2026 09:43:15 +0000
Message-ID: <600167.rc5014914283@nixpkgs.nixlore.dev>
In-Reply-To: <600167.patch.39829eeabfd5@nixpkgs.nixlore.dev>
References: <600167@nixpkgs.nixlore.dev> <600167.patch.39829eeabfd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600167#discussion_r5014914283
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222094315.TBN3NVZa--gb-p23als5dTC4nNs12nwmURIvxLQHDX4@z>

> diff --git a/nixos/modules/programs/wayland/jay.nix b/nixos/modules/programs/wayland/jay.nix
> @@ -0,0 +1,48 @@
> [...]
> +          configPackages = [ cfg.package ];
> +        };
> +      }
> +
> +      (import ./wayland-session.nix {
> +        inherit lib pkgs;
> +        enableWlrPortal = false;
> +        enableXWayland = true;

(non-blocking) according to the [source](https://github.com/mahkoh/jay) jay is a native wayland compositor. Additionally, Most apps nowadays don't need xwayland anymore. Therefore, this should be removed, because [`programs.xwayland.enable`](https://search.nixos.org/options?channel=unstable&query=xwayland&type=options) has it's own option
