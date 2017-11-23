From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Bintools Wrapper: Init by refactoring out of cc-wrapper, take 2
Date: Thu, 23 Nov 2017 00:37:45 +0000
Message-ID: <29396.rc152707898@nixpkgs.nixlore.dev>
In-Reply-To: <29396.patch.8e557ed2c58e@nixpkgs.nixlore.dev>
References: <29396@nixpkgs.nixlore.dev> <29396.patch.8e557ed2c58e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29396#discussion_r152707898
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/add-flags.sh b/pkgs/build-support/cc-wrapper/add-flags.sh
> @@ -66,17 +55,9 @@ if [ -e @out@/nix-support/gnat-cflags ]; then
> [...]
>  fi
> 
> -if [ -e @out@/nix-support/libc-ldflags ]; then
> -    NIX_@infixSalt@_LDFLAGS+=" $(< @out@/nix-support/libc-ldflags)"
> -fi
> -
>  if [ -e @out@/nix-support/cc-ldflags ]; then
>      NIX_@infixSalt@_LDFLAGS+=" $(< @out@/nix-support/cc-ldflags)"

I tried to make this use `CFLAGS_LINK` instead of `LDFLAGS` for better layering, but that changed the priority breaking stdenv (as the bootstrap tools lib directory will resolve so much).
