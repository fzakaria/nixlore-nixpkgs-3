From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lcalc: init at 1.23
Date: Sun, 15 Apr 2018 09:46:09 +0000
Message-ID: <38796.rc181576549@nixpkgs.nixlore.dev>
In-Reply-To: <38796.rc181548638@nixpkgs.nixlore.dev>
References: <38796@nixpkgs.nixlore.dev> <38796.rc181548638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38796#discussion_r181576549
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/lcalc/default.nix b/pkgs/development/libraries/science/math/lcalc/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +    })
> +
> +    # based on gentoos makefile patch -- fix paths, adhere to flags
> +    ./makefile.patch
> +  ];
> +
> +  installFlags = [
> +    "DESTDIR=${placeholder "out"}"

Doesn't work in this case:

```
installing
install flags: install SHELL=/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash PARI_DEFINE=-DINCLUDE_PARI PARI_PREFIX=/nix/store/zmmdpgflz2fqmqkkc7d92k4qv3rvfs6h-pari-2.9.4 PREFIX=/nix/store/a8ckm9idhhvb3lwnk2jgz8pwjaiisf9h-lcalc-1.23
install -d /bin
install -d /lib
install -d /include/libLfunction
install: cannot create directory '/include': Permission denied
make: *** [Makefile:273: install] Error 1
builder for '/nix/store/v3kdhl15p1sy49766gydgpf8hm6cdq8r-lcalc-1.23.drv' failed with exit code 2
```
