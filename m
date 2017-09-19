From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: Clean up dynamic linking with x86 multilib
Date: Tue, 19 Sep 2017 15:45:22 +0000
Message-ID: <29568.rc139733789@nixpkgs.nixlore.dev>
In-Reply-To: <29568.patch.fdbda216b186@nixpkgs.nixlore.dev>
References: <29568@nixpkgs.nixlore.dev> <29568.patch.fdbda216b186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29568#discussion_r139733789
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/ld-wrapper.sh b/pkgs/build-support/cc-wrapper/ld-wrapper.sh
> @@ -83,6 +93,12 @@ if [ "$NIX_@infixSalt@_DONT_SET_RPATH" != 1 ] || [ "$NIX_@infixSalt@_SET_BUILD_I
>              -l)
>                  libs["lib${p}.so"]=1
>                  ;;
> +            -m)
> +                case "$p" in
> +                    elf_i386) link32=1;;
> +                    *)        link32=0;;

I assume only the last `-m` flag matters.
