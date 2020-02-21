From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tree-wide: Fix with nixUnstable
Date: Fri, 21 Feb 2020 14:44:44 +0000
Message-ID: <80724.rc382619004@nixpkgs.nixlore.dev>
In-Reply-To: <80724.rc382576771@nixpkgs.nixlore.dev>
References: <80724@nixpkgs.nixlore.dev> <80724.rc382576771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80724#discussion_r382619004
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-install.sh b/nixos/modules/installer/tools/nixos-install.sh
> @@ -102,6 +102,7 @@ if [[ -z $system ]]; then
>      outLink="$tmpdir/system"
>      nix build --out-link "$outLink" --store "$mountPoint" "${extraBuildFlags[@]}" \
>          --extra-substituters "$sub" \
> +        --option experimental-features nix-command \

Do we revert e88f28965a7d76e83478d3ae6fcddc165b1c94f1?
