From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Python tix module
Date: Wed, 04 Jan 2017 14:17:39 +0000
Message-ID: <21643.rc94589644@nixpkgs.nixlore.dev>
In-Reply-To: <21643.rc94588470@nixpkgs.nixlore.dev>
References: <21643@nixpkgs.nixlore.dev> <21643.rc94588470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21643#discussion_r94589644
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/2.7/default.nix b/pkgs/development/interpreters/python/cpython/2.7/default.nix
> @@ -121,7 +122,7 @@ let
>  
>    buildInputs =
>      optional (stdenv ? cc && stdenv.cc.libc != null) stdenv.cc.libc ++
> -    [ bzip2 openssl zlib ]
> +    [ bzip2 openssl zlib makeWrapper]
>      ++ optionals stdenv.isCygwin [ expat libffi ]
>      ++ [ db gdbm ncurses sqlite readline ]
>      ++ optionals x11Support [ tcl tk xlibsWrapper libX11 ]

Not sure to understand well : Do you want me to put makeWrapper in `[ tcl tk libX11 xproto tix ]` ?
