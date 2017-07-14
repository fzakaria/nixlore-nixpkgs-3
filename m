From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: Unify and improve dynamic linker flag logic
Date: Fri, 14 Jul 2017 15:37:33 +0000
Message-ID: <27368.rc127485236@nixpkgs.nixlore.dev>
In-Reply-To: <27368.patch.aca5ba405e95@nixpkgs.nixlore.dev>
References: <27368@nixpkgs.nixlore.dev> <27368.patch.aca5ba405e95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27368#discussion_r127485236
X-GitHub-Login: copumpkin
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

Is the guessing part really necessary/likely to succeed? I'd just fail 😄 but I guess my platforms are easier to deal with!
