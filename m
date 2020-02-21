From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tree-wide: Fix with nixUnstable
Date: Fri, 21 Feb 2020 13:15:40 +0000
Message-ID: <80724.rc382574849@nixpkgs.nixlore.dev>
In-Reply-To: <80724.patch.e744c47db5fe@nixpkgs.nixlore.dev>
References: <80724@nixpkgs.nixlore.dev> <80724.patch.e744c47db5fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80724#discussion_r382574849
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-rebuild.sh b/nixos/modules/installer/tools/nixos-rebuild.sh
> @@ -27,6 +27,7 @@ profile=/nix/var/nix/profiles/system
>  buildHost=
>  targetHost=
>  maybeSudo=()
> +NIX="nix --option experimental-features nix-command"

We can't do this, because passing `--experimental-features` overrides the setting in nix.conf. So it might *disable* other features.
