From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tree-wide: Fix with nixUnstable
Date: Fri, 21 Feb 2020 13:28:10 +0000
Message-ID: <80724.rc382580281@nixpkgs.nixlore.dev>
In-Reply-To: <80724.rc382574849@nixpkgs.nixlore.dev>
References: <80724@nixpkgs.nixlore.dev> <80724.rc382574849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80724#discussion_r382580281
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-rebuild.sh b/nixos/modules/installer/tools/nixos-rebuild.sh
> @@ -27,6 +27,7 @@ profile=/nix/var/nix/profiles/system
>  buildHost=
>  targetHost=
>  maybeSudo=()
> +NIX="nix --option experimental-features nix-command"

That is really unfortunate, it means we cannot dogfood nix commands.
