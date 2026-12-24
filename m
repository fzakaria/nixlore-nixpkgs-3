From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stdenv/{cargo,ninja,cmake,make}: support jobservers
Date: Thu, 24 Dec 2026 12:05:41 +0000
Message-ID: <594615.rc5045983021@nixpkgs.nixlore.dev>
In-Reply-To: <594615.patch.cb6a8a2f0fd8@nixpkgs.nixlore.dev>
References: <594615@nixpkgs.nixlore.dev> <594615.patch.cb6a8a2f0fd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594615#discussion_r5045983021
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -1518,11 +1523,14 @@ buildPhase() {
> [...]
> -            ${enableParallelBuilding:+-j${NIX_BUILD_CORES}}
>              SHELL="$SHELL"
>          )
>          concatTo flagsArray makeFlags makeFlagsArray buildFlags buildFlagsArray
>  
> +        if [[ -n "${enableParallelBuilding-}" ]] && ! inJobserver; then
> +            flagsArray+=("-j${NIX_BUILD_CORES}")
> +        fi

set j to 1 in case enableParallelBuilding not set, similar to ninja:
```
    elif [ -z "${enableParallelBuilding-1}" ]; then
        flagsArray+=("-j1")
    fi
```
