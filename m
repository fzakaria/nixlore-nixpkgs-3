From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gdb: configure with stdenv.cc.cc.lib safe path
Date: Wed, 20 Nov 2019 13:54:03 +0000
Message-ID: <73574.rc348492457@nixpkgs.nixlore.dev>
In-Reply-To: <73574.rc348159532@nixpkgs.nixlore.dev>
References: <73574@nixpkgs.nixlore.dev> <73574.rc348159532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73574#discussion_r348492457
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

I have not worked much with autoconf; can I just specify multiple `--with-auto-load-safe-path=/some/path` or do I give it a comma/colon-separated list of paths?
