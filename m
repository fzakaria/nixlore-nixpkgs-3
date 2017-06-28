From: "Balletie" <Balletie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pharo: 5.0 -> 6.0
Date: Wed, 28 Jun 2017 21:36:14 +0000
Message-ID: <26924.rc124663281@nixpkgs.nixlore.dev>
In-Reply-To: <26924.patch.2b3dcfab041e@nixpkgs.nixlore.dev>
References: <26924@nixpkgs.nixlore.dev> <26924.patch.2b3dcfab041e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26924#discussion_r124663281
X-GitHub-Login: Balletie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/pharo/vm/build-vm.nix b/pkgs/development/pharo/vm/build-vm.nix
> @@ -1,76 +1,103 @@
> [...]
> 
> -    chmod +x $prefix/bin/${binary-basename}-x $prefix/bin/${binary-basename}-nox
> +  enableParallelBuilding = true;
> 
> -    ln -s "${pharo-share}/lib/"*.sources $prefix/lib/$name
> -  '';
> +  # Note: Force gcc6 because gcc5 crashes when compiling the VM.
> +  buildInputs = [ bash unzip glibc openssl gcc6 mesa freetype xorg.libX11 xorg.libICE xorg.libSM alsaLib cairo pharo-share libuuid autoreconfHook ];

Some of these are only build-time dependencies, e.g. unzip, gcc. Those should be listed as `nativeBuildInputs` instead, since `buildInputs` is meant for runtime dependencies
