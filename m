From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Python tix module
Date: Wed, 04 Jan 2017 14:09:47 +0000
Message-ID: <21643.rc94588470@nixpkgs.nixlore.dev>
In-Reply-To: <21643.patch.a6e3d713614d@nixpkgs.nixlore.dev>
References: <21643@nixpkgs.nixlore.dev> <21643.patch.a6e3d713614d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21643#discussion_r94588470
X-GitHub-Login: FRidh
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

` ++ optionals x11Support [ tcl tk libX11 xproto tix ]`

Then you should be able to get rid of the wrapper. At least, I made the change and it seems to work.
