From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Pycuda: bump cudatoolkit dependency, fix boost, fix build
Date: Sun, 17 May 2020 20:33:39 +0000
Message-ID: <88031.rc426301989@nixpkgs.nixlore.dev>
In-Reply-To: <88031.rc426301799@nixpkgs.nixlore.dev>
References: <88031@nixpkgs.nixlore.dev> <88031.rc426301799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88031#discussion_r426301989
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

It fails with
```
y37 -lboost_thread -lcuda -lcurand -lpython3.7m -o build/lib.linux-x86_64-3.7/pycuda/_driver.cpython-37m-x86_64-linux-gnu.so
/nix/store/a57856fs4m8ir6vlv14h3gq3sv9aq2lb-binutils-2.31.1/bin/ld: cannot find -lboost_python-py37
collect2: error: ld returned 1 exit status
```
