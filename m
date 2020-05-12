From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: strip more things in cross
Date: Tue, 12 May 2020 19:30:43 +0000
Message-ID: <87435.rc423981406@nixpkgs.nixlore.dev>
In-Reply-To: <87435.rc423443432@nixpkgs.nixlore.dev>
References: <87435@nixpkgs.nixlore.dev> <87435.rc423443432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87435#discussion_r423981406
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/libtool/libtool2.nix b/pkgs/development/tools/misc/libtool/libtool2.nix
> @@ -26,9 +26,7 @@ stdenv.mkDerivation rec {
>  
>    enableParallelBuilding = true;
>  
> -  # Don't run the native `strip' when cross-compiling.  This breaks at least
> -  # with `.a' files for MinGW.
> -  dontStrip = stdenv.hostPlatform != stdenv.buildPlatform;
> +  dontStrip = false;

originally it was to avoid a mass rebuild, but given this is a mass rebuild anyway, removing it makes sense.
