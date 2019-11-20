From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gdb: configure with stdenv.cc.cc.lib safe path
Date: Wed, 20 Nov 2019 16:12:50 +0000
Message-ID: <73574.rc348576611@nixpkgs.nixlore.dev>
In-Reply-To: <73574.rc348159532@nixpkgs.nixlore.dev>
References: <73574@nixpkgs.nixlore.dev> <73574.rc348159532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73574#discussion_r348576611
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/gdb/default.nix b/pkgs/development/tools/misc/gdb/default.nix
> @@ -70,6 +70,7 @@ stdenv.mkDerivation rec {
>      "--with-gmp=${gmp.dev}"
>      "--with-mpfr=${mpfr.dev}"
>      "--with-expat" "--with-libexpat-prefix=${expat.dev}"
> +    "--with-auto-load-safe-path=${stdenv.cc.cc.lib}"

https://sourceware.org/git/gitweb.cgi?p=binutils-gdb.git;a=blob;f=gdb/configure.ac;h=6ba7c5cfa4f1d287255235e2929206df52efe7ef;hb=HEAD#l126

It's apparently `:` and the default value is '$debugdir:$datadir/auto-load'
