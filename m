From: "Balletie" <Balletie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pharo: 5.0 -> 6.0
Date: Wed, 28 Jun 2017 21:41:30 +0000
Message-ID: <26924.rc124664332@nixpkgs.nixlore.dev>
In-Reply-To: <26924.rc124663281@nixpkgs.nixlore.dev>
References: <26924@nixpkgs.nixlore.dev> <26924.rc124663281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26924#discussion_r124664332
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

FYI I've done this in my small PR (#25681), but maybe `bash` should be a runtime dependency.
