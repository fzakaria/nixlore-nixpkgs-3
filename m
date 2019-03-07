From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixos-install: tell the user what to do if setting a root password failed
Date: Thu, 07 Mar 2019 22:10:23 +0000
Message-ID: <56790.rc263590673@nixpkgs.nixlore.dev>
In-Reply-To: <56790.patch.eaf98c7bcf12@nixpkgs.nixlore.dev>
References: <56790@nixpkgs.nixlore.dev> <56790.patch.eaf98c7bcf12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56790#discussion_r263590673
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-install.sh b/nixos/modules/installer/tools/nixos-install.sh
> @@ -138,7 +138,18 @@ fi
> [...]
> +        set +e
> +        nixos-enter --root "$mountPoint" -c 'echo "setting root password..." && /nix/var/nix/profiles/system/sw/bin/passwd'
> +        exit_code=$?
> +        set -e
> +
> +        if [[ $exit_code != 0 ]]; then
> +            echo "Setting a root password failed with the above printed error."
> +            echo "You can set the root password manually by executing \`nixos-enter --root $mountPoint\` and then running \`passwd\` in the shell of the new system."

You should use `${mountPoint@Q}` to have it output a working command with proper escaping.
