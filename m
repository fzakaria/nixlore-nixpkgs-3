From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tree-wide: Fix with nixUnstable
Date: Fri, 21 Feb 2020 13:17:07 +0000
Message-ID: <80724.rc382575549@nixpkgs.nixlore.dev>
In-Reply-To: <80724.patch.94a585027936@nixpkgs.nixlore.dev>
References: <80724@nixpkgs.nixlore.dev> <80724.patch.94a585027936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80724#discussion_r382575549
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
> @@ -452,7 +452,7 @@ in
>      system.activationScripts.nix = stringAfter [ "etc" "users" ]
>        ''
>          # Create directories in /nix.
> -        ${nix}/bin/nix ping-store --no-net
> +        ${nix}/bin/nix --option experimental-features nix-command ping-store --no-net

Probably we should replace `nix ping-store` by some other dummy command that opens the store. I think even something like `nix-store -q` without arguments will do this.
