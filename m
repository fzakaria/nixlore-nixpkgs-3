From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] musl-cross, native-musl, cross fixes, oh my!
Date: Tue, 13 Feb 2018 18:38:50 +0000
Message-ID: <34645.rc167960532@nixpkgs.nixlore.dev>
In-Reply-To: <34645.rc167931175@nixpkgs.nixlore.dev>
References: <34645@nixpkgs.nixlore.dev> <34645.rc167931175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34645#discussion_r167960532
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nettle/generic.nix b/pkgs/development/libraries/nettle/generic.nix
> @@ -12,16 +12,18 @@ stdenv.mkDerivation (rec {
> [...]
> +  doCheck = (stdenv.system != "i686-cygwin" && !stdenv.isDarwin && stdenv.buildPlatform == stdenv.hostPlatform);
>  
>    enableParallelBuilding = true;
>  
>    patches = stdenv.lib.optional (stdenv.system == "i686-cygwin")
>                ./cygwin.patch;
>  
> +  configureFlags = '' CC_FOR_BUILD=${buildPackages.stdenv.cc.targetPrefix}gcc '';

aw man, yikes.  Fixed this and few other things, thanks!
