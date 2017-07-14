From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: Unify and improve dynamic linker flag logic
Date: Fri, 14 Jul 2017 13:05:25 +0000
Message-ID: <27368.rc127451649@nixpkgs.nixlore.dev>
In-Reply-To: <27368.rc127375033@nixpkgs.nixlore.dev>
References: <27368@nixpkgs.nixlore.dev> <27368.rc127375033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27368#discussion_r127451649
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -175,39 +173,38 @@ stdenv.mkDerivation {
> [...]
> -    '' else if dynamicLinker != null then ''
> -      dynamicLinker="${libc_lib}/lib/$dynamicLinker"
> -      echo $dynamicLinker > $out/nix-support/dynamic-linker
> -
> -      if [ -e ${libc_lib}/lib/32/ld-linux.so.2 ]; then
> -        echo ${libc_lib}/lib/32/ld-linux.so.2 > $out/nix-support/dynamic-linker-m32
> +    + optionalString (libc != null) (''
> +      set | grep nullglob

Haha indeed
