From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-prepare-root: chmod if dir already exists, fixes #22413
Date: Wed, 01 Nov 2017 16:34:33 +0000
Message-ID: <31071.rc148312440@nixpkgs.nixlore.dev>
In-Reply-To: <31071.patch.2c9e195eedad@nixpkgs.nixlore.dev>
References: <31071@nixpkgs.nixlore.dev> <31071.patch.2c9e195eedad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31071#discussion_r148312440
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-prepare-root.sh b/nixos/modules/installer/tools/nixos-prepare-root.sh
> @@ -30,25 +30,39 @@ if ! test -e "$mountPoint"; then
> [...]
>  fi
>  
> +setupDir() {
> +    mode="$1"
> +    shift
> +
> +    for dir in $@; do
> +	if [ -d "$dir" ]; then

Odd indentaton
