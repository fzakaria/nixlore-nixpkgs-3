From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ld-wrapper: Optimize expanding rpath
Date: Wed, 26 Jul 2017 22:45:06 +0000
Message-ID: <27657.rc129715094@nixpkgs.nixlore.dev>
In-Reply-To: <27657.patch.4964b104b946@nixpkgs.nixlore.dev>
References: <27657@nixpkgs.nixlore.dev> <27657.patch.4964b104b946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27657#discussion_r129715094
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/ld-wrapper.sh b/pkgs/build-support/cc-wrapper/ld-wrapper.sh
> @@ -84,49 +85,60 @@ if [ "$NIX_DONT_SET_RPATH" != 1 ]; then
> [...]
> -            # its directory to the rpath.
> -            path="$(dirname "$p")";
> -            addToRPath "${path}"
> -        fi
> +        case "$p" in
> +            -L)
> +                addToLibPath "${p2}"
> +                n=$((n + 1))

...make these `n+=1` or `let ++n`. (Do `++n` not `n++` or risk a non-0 exit status---that bit me recently.)
