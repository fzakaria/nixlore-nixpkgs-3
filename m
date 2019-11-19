From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gdb: configure with stdenv.cc.cc.lib safe path
Date: Tue, 19 Nov 2019 20:51:12 +0000
Message-ID: <73574.rc348159532@nixpkgs.nixlore.dev>
In-Reply-To: <73574.patch.2c50bd398463@nixpkgs.nixlore.dev>
References: <73574@nixpkgs.nixlore.dev> <73574.patch.2c50bd398463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73574#discussion_r348159532
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/gdb/default.nix b/pkgs/development/tools/misc/gdb/default.nix
> @@ -70,6 +70,7 @@ stdenv.mkDerivation rec {
>      "--with-gmp=${gmp.dev}"
>      "--with-mpfr=${mpfr.dev}"
>      "--with-expat" "--with-libexpat-prefix=${expat.dev}"
> +    "--with-auto-load-safe-path=${stdenv.cc.cc.lib}"

Or should we perhaps use a `safePaths ? [ stdenv.cc.cc.lib ]` option?
