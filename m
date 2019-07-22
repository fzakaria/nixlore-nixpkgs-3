From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] disk_indicator: 2014-05-19 -> 2018-12-18
Date: Mon, 22 Jul 2019 07:36:46 +0000
Message-ID: <65230.rc305707811@nixpkgs.nixlore.dev>
In-Reply-To: <65230.patch.fcec18c242f4@nixpkgs.nixlore.dev>
References: <65230@nixpkgs.nixlore.dev> <65230.patch.fcec18c242f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65230#discussion_r305707811
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/disk-indicator/default.nix b/pkgs/os-specific/linux/disk-indicator/default.nix
> @@ -1,22 +1,24 @@
> [...]
>  
>    buildInputs = [ libX11 ];
>  
>    patchPhase = ''
> -    substituteInPlace ./makefile --replace "COMPILER=c99" "COMPILER=gcc -std=c99"
> -    substituteInPlace ./makefile --replace "COMPILE_FLAGS=" "COMPILE_FLAGS=-O2 "
> +    substituteInPlace ./Makefile --replace "COMPILER=c99" "COMPILER=gcc -std=c99"
> +    substituteInPlace ./Makefile --replace "COMPILE_FLAGS=" "COMPILE_FLAGS=-O2 "

You can pass multiple parameters to substituteInPlace:
```
    substituteInPlace ./Makefile \
      --replace "COMPILER=c99" "COMPILER=gcc -std=c99" \
      --replace "COMPILE_FLAGS=" "COMPILE_FLAGS=-O2 "
```
