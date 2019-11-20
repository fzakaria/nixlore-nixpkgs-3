From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gdb: configure with stdenv.cc.cc.lib safe path
Date: Wed, 20 Nov 2019 08:26:13 +0000
Message-ID: <73574.rc348343456@nixpkgs.nixlore.dev>
In-Reply-To: <73574.rc348159532@nixpkgs.nixlore.dev>
References: <73574@nixpkgs.nixlore.dev> <73574.rc348159532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73574#discussion_r348343456
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/gdb/default.nix b/pkgs/development/tools/misc/gdb/default.nix
> @@ -70,6 +70,7 @@ stdenv.mkDerivation rec {
>      "--with-gmp=${gmp.dev}"
>      "--with-mpfr=${mpfr.dev}"
>      "--with-expat" "--with-libexpat-prefix=${expat.dev}"
> +    "--with-auto-load-safe-path=${stdenv.cc.cc.lib}"

I'd prefer this (the parameter)
