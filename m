From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openmpi: make build reproducible and fix compiler wrappers
Date: Sun, 07 Apr 2019 10:20:34 +0000
Message-ID: <58964.rc272827634@nixpkgs.nixlore.dev>
In-Reply-To: <58964.rc272819965@nixpkgs.nixlore.dev>
References: <58964@nixpkgs.nixlore.dev> <58964.rc272819965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58964#discussion_r272827634
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openmpi/default.nix b/pkgs/development/libraries/openmpi/default.nix
> @@ -49,6 +56,16 @@ in stdenv.mkDerivation rec {
>      rm -f $out/lib/*.la
>     '';
>  
> +  postFixup = ''
> +    # default compilers should be indentical to the
> +    # compilers at build time
> +
> +    sed -i 's:compiler=.*:compiler=${stdenv.cc}/bin/cc:' $out/share/openmpi/mpicc-wrapper-data.txt

Cross compilation is still a mystery to me but this probably only works if `hostPlatform == buildPlatform`. How would I get the compilers of the target platform? cc @Mic92
