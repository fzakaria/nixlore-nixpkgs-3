From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Pycuda: bump cudatoolkit dependency, fix boost, fix build
Date: Sun, 17 May 2020 20:34:53 +0000
Message-ID: <88031.rc426302101@nixpkgs.nixlore.dev>
In-Reply-To: <88031.rc426301799@nixpkgs.nixlore.dev>
References: <88031@nixpkgs.nixlore.dev> <88031.rc426301799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88031#discussion_r426302101
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycuda/default.nix b/pkgs/development/python-modules/pycuda/default.nix
> @@ -29,11 +29,12 @@ buildPythonPackage rec {
> [...]
>  
> -  preConfigure = ''
> +  preConfigure = with stdenv.lib.versions; ''
>      ${python.interpreter} configure.py --boost-inc-dir=${boost.dev}/include \
>                            --boost-lib-dir=${boost}/lib \
>                            --no-use-shipped-boost \
> -                          --boost-python-libname=boost_python${stdenv.lib.optionalString isPy3k "3"}
> +                          --boost-python-libname=boost_python${major python.version}${minor python.version} \

note the presence of the dash in the library name `-lboost_python-py37` which shouldn't be there
