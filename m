From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixos-installer: use temporary directory on target filesystem
Date: Fri, 08 May 2020 15:35:19 +0000
Message-ID: <85996.rc422212849@nixpkgs.nixlore.dev>
In-Reply-To: <85996.rc422211185@nixpkgs.nixlore.dev>
References: <85996@nixpkgs.nixlore.dev> <85996.rc422211185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85996#discussion_r422212849
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-install.sh b/nixos/modules/installer/tools/nixos-install.sh
> @@ -83,8 +83,11 @@ if [[ ! -e $NIXOS_CONFIG && -z $system ]]; then
> [...]
>  
>  # A place to drop temporary stuff.
> +tmpdir="$(mktemp -d -p $mountPoint)"
>  trap "rm -rf $tmpdir" EXIT
> -tmpdir="$(mktemp -d)"
> +
> +# store temporary files on target filesystem by default
> +export TMPDIR=${TMPDIR:-$tmpdir}

`TMPDIR`  is used by `nix build`.
