From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] auto-patchelf: don't use grep -q, as it causes Broken pipe
Date: Thu, 07 Mar 2019 17:36:49 +0000
Message-ID: <56958.rc263491080@nixpkgs.nixlore.dev>
In-Reply-To: <56958.patch.87dfe893bdd1@nixpkgs.nixlore.dev>
References: <56958@nixpkgs.nixlore.dev> <56958.patch.87dfe893bdd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56958#discussion_r263491080
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.sh b/pkgs/build-support/setup-hooks/auto-patchelf.sh
> @@ -15,8 +15,10 @@ isExecutable() {
> [...]
>      # executables, as they typically have an INTERP section but their ELF type
>      # is DYN.
> -    LANG=C readelf -h -l "$1" 2> /dev/null \
> -        | grep -q '^ *Type: *EXEC\>\|^ *INTERP\>'
> +    isExeResult="$(LANG=C readelf -h -l "$1" 2> /dev/null \
> +        | grep '^ *Type: *EXEC\>\|^ *INTERP\>')"
> +    # not using grep -q, because it can cause Broken pipe
> +    [ -n "$isExeResult" ]

What about using `grep -q -m1` instead? This should stop after a match has been found and not result in a broken pipe error.
