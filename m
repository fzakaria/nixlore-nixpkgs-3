From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: Unify and improve dynamic linker flag logic
Date: Fri, 14 Jul 2017 18:35:18 +0000
Message-ID: <27368.rc127522044@nixpkgs.nixlore.dev>
In-Reply-To: <27368.rc127485236@nixpkgs.nixlore.dev>
References: <27368@nixpkgs.nixlore.dev> <27368.rc127485236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27368#discussion_r127522044
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -175,39 +173,38 @@ stdenv.mkDerivation {
> [...]
> -      echo $dynamicLinker > $out/nix-support/dynamic-linker
> -
> -      if [ -e ${libc_lib}/lib/32/ld-linux.so.2 ]; then
> -        echo ${libc_lib}/lib/32/ld-linux.so.2 > $out/nix-support/dynamic-linker-m32
> +    + optionalString (libc != null) (''
> +      set | grep nullglob
> +      if [[ -z ''${dynamicLinker+x} ]]; then
> +        echo "Don't know the name of the dynamic linker for platform '${targetPlatform.config}', so guessing instead." >&2

@copumpkin that is what the old `gcc-cross-wrapper` used---that was hacked in conditionally in the cross case but I think its just more consistent to use it across the board. It only really works on Linux, but so are most of the static cases Linux.
