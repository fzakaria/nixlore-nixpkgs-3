From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] disk_indicator: 2014-05-19 -> 2018-12-18
Date: Mon, 22 Jul 2019 07:38:18 +0000
Message-ID: <65230.rc305708439@nixpkgs.nixlore.dev>
In-Reply-To: <65230.patch.fcec18c242f4@nixpkgs.nixlore.dev>
References: <65230@nixpkgs.nixlore.dev> <65230.patch.fcec18c242f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65230#discussion_r305708439
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/disk-indicator/default.nix b/pkgs/os-specific/linux/disk-indicator/default.nix
> @@ -1,22 +1,24 @@
> [...]
> +    substituteInPlace ./Makefile --replace "COMPILER=c99" "COMPILER=gcc -std=c99"
> +    substituteInPlace ./Makefile --replace "COMPILE_FLAGS=" "COMPILE_FLAGS=-O2 "
> +    patchShebangs ./configure.sh
>    '';
>  
> -  buildPhase = "make -f makefile";
> +  configurePhase = "./configure.sh --all";
> +  buildPhase = "make -f Makefile";

Redundant. ```make``` will by default look for a ```Makefile```.
