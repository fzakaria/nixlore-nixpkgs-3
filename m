From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cpupower, pciutils: enable cross compiling
Date: Mon, 29 Jan 2018 22:59:55 +0000
Message-ID: <34312.rc164592131@nixpkgs.nixlore.dev>
In-Reply-To: <34312.patch.84f54b898aaf@nixpkgs.nixlore.dev>
References: <34312@nixpkgs.nixlore.dev> <34312.patch.84f54b898aaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34312#discussion_r164592131
X-GitHub-Login: Ericson2314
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

This shouldn't be `stdenv.hostPlatform.config`, right? (The practical difference is the trailing `-`, the conceptual difference is what I wrote identifies the platform, whereas that is just the disambiguating prefix of the compiler and need not be anything in particular.
