From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swift: 6.4.2 -> 6.4.4
Date: Fri, 18 Dec 2026 04:38:06 +0000
Message-ID: <604038.rc4972973228@nixpkgs.nixlore.dev>
In-Reply-To: <604038.patch.f77ead2103eb@nixpkgs.nixlore.dev>
References: <604038@nixpkgs.nixlore.dev> <604038.patch.f77ead2103eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604038#discussion_r4972973228
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218043806.aLxyeZa_uXN8tdspE7KEhdCERvn2YciovwvFCVNjarA@z>

> diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-tools-protocols/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift-tools-protocols/package.nix
> @@ -72,6 +72,19 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      find "''${!outputLib}/lib" -name '*.dylib' \
> +        -printf "-change\0@rpath/%f\0''${!outputLib}/lib/%f\0"
> +    )
> +    while IFS= read -d "" dylib; do
> +      dylib_name=$(basename "$dylib")
> +      echo "$dylib: fixing dylib"
> +      install_name_tool "$dylib" -id "$dylib" "''${args[@]}"
> +      dylibs+=("$dylib")

Seems like something is wrong here, you're computing `dylib_name` from `dylib` but then only use `dylib` itself for the rest of the contents of the loop
