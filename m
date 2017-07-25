From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pypy: 5.6 -> 5.8
Date: Tue, 25 Jul 2017 10:30:10 +0000
Message-ID: <27636.rc129268515@nixpkgs.nixlore.dev>
In-Reply-To: <27636.patch.189bba047e04@nixpkgs.nixlore.dev>
References: <27636@nixpkgs.nixlore.dev> <27636.patch.189bba047e04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27636#discussion_r129268515
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/pypy/2.7/default.nix b/pkgs/development/interpreters/python/pypy/2.7/default.nix
> @@ -23,22 +23,20 @@ in stdenv.mkDerivation rec {
> [...]
> +    ];
> +
> +    postPatch = ''
>        substituteInPlace "lib-python/2.7/lib-tk/Tix.py" --replace "os.environ.get('TIX_LIBRARY')" "os.environ.get('TIX_LIBRARY') or '${tix}/lib'"
>      '';
> 
>      buildInputs = [ bzip2 openssl pkgconfig python libffi ncurses expat sqlite tk tcl xlibsWrapper libX11 makeWrapper gdbm db ]
> +      ++ (with pythonPackages; [ pycparser ])

Maybe its good to use `python.withPackages` here so that its clear that `pycparser` is for that instance of Python.
