From: "EvilBoi123" <EvilBoi123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/jay: init modules and add myself as maintainers list
Date: Tue, 22 Dec 2026 12:46:52 +0000
Message-ID: <600167.rc5017323865@nixpkgs.nixlore.dev>
In-Reply-To: <600167.rc5014914283@nixpkgs.nixlore.dev>
References: <600167@nixpkgs.nixlore.dev> <600167.rc5014914283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600167#discussion_r5017323865
X-GitHub-Login: EvilBoi123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

i think you're right tho, i tested, the xwayland apps works, obs also can change the output workspace. so i will be removing it
