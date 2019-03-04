From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixos-install: tell the user what to do if setting a root password failed
Date: Mon, 04 Mar 2019 00:26:25 +0000
Message-ID: <56790.rc261897220@nixpkgs.nixlore.dev>
In-Reply-To: <56790.rc261884665@nixpkgs.nixlore.dev>
References: <56790@nixpkgs.nixlore.dev> <56790.rc261884665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56790#discussion_r261897220
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-install.sh b/nixos/modules/installer/tools/nixos-install.sh
> @@ -138,7 +138,16 @@ fi
> [...]
> +    set +e
>      nixos-enter --root "$mountPoint" -c '[[ -e /nix/var/nix/profiles/system/sw/bin/passwd ]] && echo "setting root password..." && /nix/var/nix/profiles/system/sw/bin/passwd'
> +    exit_code=$?
> +    set -e
> +
> +    if [[ $exit_code != 0 ]]; then
> +        echo "Setting a root password failed with the above printed error."
> +        echo 'You can set the root password manually by executing `nixos-enter` and then runnig `passwd` in the shell of the new system.'

You're right, the mount point should be shown as well. And indeed, `nixos-enter` also breaks if the `[[ -e ... ]]` check breaks. I'll fix that :)
