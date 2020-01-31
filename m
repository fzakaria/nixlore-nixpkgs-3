From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] minetest: update to 5.1.0 and build on Darwin
Date: Fri, 31 Jan 2020 21:41:50 +0000
Message-ID: <77967.rc373698384@nixpkgs.nixlore.dev>
In-Reply-To: <77967.patch.12984d2791ef@nixpkgs.nixlore.dev>
References: <77967@nixpkgs.nixlore.dev> <77967.patch.12984d2791ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77967#discussion_r373698384
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/leveldb/default.nix b/pkgs/development/libraries/leveldb/default.nix
> @@ -16,8 +16,8 @@ stdenv.mkDerivation rec {
>    '';
>  
>    installPhase = (stdenv.lib.optionalString stdenv.isDarwin ''
> -    for file in out-shared/*.dylib*; do
> -      install_name_tool -id $out/lib/$file $file
> +    for file in out-shared/*.dylib.*.*; do
> +      install_name_tool -id $out/lib/$(basename $file) $file

We have a `fixDarwinDylibNames` helper for projects that don't set the install name correctly.
