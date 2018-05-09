From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] [WIP] mingw-w64 for haskell cross compilation with ghc.
Date: Wed, 09 May 2018 17:18:37 +0000
Message-ID: <37254.rc187112591@nixpkgs.nixlore.dev>
In-Reply-To: <37254.patch.68d2d15f0017@nixpkgs.nixlore.dev>
References: <37254@nixpkgs.nixlore.dev> <37254.patch.68d2d15f0017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37254#discussion_r187112591
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rocksdb/default.nix b/pkgs/development/libraries/rocksdb/default.nix
> @@ -33,6 +33,10 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [ which perl snappy google-gflags ];
>    buildInputs = [ zlib bzip2 lz4 malloc fixDarwinDylibNames ];
>  
> +  crossAttrs = {

Please don't use `crossAttrs` I want to remove it.
