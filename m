From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-installer: retry setting password on mismatch
Date: Tue, 13 Aug 2019 19:20:32 +0000
Message-ID: <34058.rc313569937@nixpkgs.nixlore.dev>
In-Reply-To: <34058.patch.59e1275999e7@nixpkgs.nixlore.dev>
References: <34058@nixpkgs.nixlore.dev> <34058.patch.59e1275999e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34058#discussion_r313569937
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-install.sh b/nixos/modules/installer/tools/nixos-install.sh
> @@ -86,7 +86,7 @@ if [[ ! -e $NIXOS_CONFIG && -z $system ]]; then
>  fi
>  
>  # A place to drop temporary stuff.
> -trap "rm -rf $tmpdir" EXIT
> +trap 'rm -rf $tmpdir' EXIT

Manually verified that the substitution here still works, even with single quotes (bash is hard). :+1:
