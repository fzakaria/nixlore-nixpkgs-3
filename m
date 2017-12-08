From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Pd plugins
Date: Fri, 08 Dec 2017 23:15:14 +0000
Message-ID: <32465.rc155897280@nixpkgs.nixlore.dev>
In-Reply-To: <32465.rc155891236@nixpkgs.nixlore.dev>
References: <32465@nixpkgs.nixlore.dev> <32465.rc155891236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32465#discussion_r155897280
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/pd-plugins/timbreid/default.nix b/pkgs/applications/audio/pd-plugins/timbreid/default.nix
> @@ -1,30 +1,45 @@
> [...]
> -    mv timbreID-0.6.0-src/tID/* .
> -    rm -rf timbreID-0.6.0-src/tID/
> -    rm -rf timbreID-0.6.0-src/INSTALL.txt
>    '';
>  
> +  buildPhase = ''
> +    make tIDLib.o all
> + '';

without this, I get:
```
building
build flags: SHELL=/nix/store/ski5znw2b8bj5qnsncrcq6128hkrwgvq-bash-4.4-p12/bin/bash LIBDIR=\$\(out\)/lib
gcc -DPD -I/Applications/Pd-0.47-1.app/Contents/Resources/src -I/usr/local/include -Wall -W -g -fPIC -O6 -funroll-loops -fomit-frame-pointer -o "bark.o" -c "bark.c"
gcc  -Wl,--export-dynamic -shared -fPIC -o "bark.pd_linux" "bark.o" tIDLib.o -lfftw3f -lc
gcc: error: tIDLib.o: No such file or directory
make: *** [Makefile:57: bark.pd_linux] Error 1
rm bark.o
builder for ‘/nix/store/22cc8jl0ipn5y4sq3z89p8rbnz7mb6hg-timbreid-0.7.0.drv’ failed with exit code 2
```

Also, the install instructions tell you to do this.
