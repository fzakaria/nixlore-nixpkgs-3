From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tree-wide: Fix with nixUnstable
Date: Fri, 21 Feb 2020 13:19:58 +0000
Message-ID: <80724.rc382576771@nixpkgs.nixlore.dev>
In-Reply-To: <80724.patch.340f3d919e4a@nixpkgs.nixlore.dev>
References: <80724@nixpkgs.nixlore.dev> <80724.patch.340f3d919e4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80724#discussion_r382576771
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-install.sh b/nixos/modules/installer/tools/nixos-install.sh
> @@ -102,6 +102,7 @@ if [[ -z $system ]]; then
>      outLink="$tmpdir/system"
>      nix build --out-link "$outLink" --store "$mountPoint" "${extraBuildFlags[@]}" \
>          --extra-substituters "$sub" \
> +        --option experimental-features nix-command \

We could just change this back to `nix-build` (making `nixos-install` consistent with `nixos-rebuild`).
