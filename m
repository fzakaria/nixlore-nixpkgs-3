From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/46] tree-wide: nixos: /var/run -> /run
Date: Wed, 12 Dec 2018 20:32:11 +0000
Message-ID: <51918.rc241174757@nixpkgs.nixlore.dev>
In-Reply-To: <51918.rc241146529@nixpkgs.nixlore.dev>
References: <51918@nixpkgs.nixlore.dev> <51918.rc241146529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51918#discussion_r241174757
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/network-manager/default.nix b/pkgs/tools/networking/network-manager/default.nix
> @@ -94,7 +94,7 @@ in stdenv.mkDerivation rec {
>    doCheck = false; # requires /sys, the net
>  
>    preInstall = ''
> -    installFlagsArray=( "sysconfdir=$out/etc" "localstatedir=$out/var" "runstatedir=$out/var/run" )
> +    installFlagsArray=( "sysconfdir=$out/etc" "localstatedir=$out/var" "runstatedir=/run" )

Judging from the `installFlagsArray` it's so things get installed to $out/run and not /run which is outside the build prefix.
