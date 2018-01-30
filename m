From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cpupower, pciutils: enable cross compiling
Date: Tue, 30 Jan 2018 05:17:13 +0000
Message-ID: <34312.rc164642534@nixpkgs.nixlore.dev>
In-Reply-To: <34312.rc164592131@nixpkgs.nixlore.dev>
References: <34312@nixpkgs.nixlore.dev> <34312.rc164592131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34312#discussion_r164642534
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/cpupower/default.nix b/pkgs/os-specific/linux/cpupower/default.nix
> @@ -1,22 +1,21 @@
> [...]
> +    sed -i 's,/bin/pwd,${buildPackages.coreutils}/bin/pwd,' Makefile
> +    sed -i 's,/usr/bin/install,${buildPackages.coreutils}/bin/install,' Makefile
>    '';
>  
> -  buildPhase = ''
> -    make
> -  '';
> +  makeFlags = [ "CROSS=${stdenv.cc.targetPrefix}" ];

The value of `CROSS` is used as the compiler and linker prefix in the Makefile (see [here](/torvalds/linux/blob/master/tools/power/cpupower/Makefile#L101)), so isn't `targetPrefix` the right value for that?
