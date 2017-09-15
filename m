From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valgrind: Fix darwin build
Date: Fri, 15 Sep 2017 19:28:02 +0000
Message-ID: <29254.rc139231644@nixpkgs.nixlore.dev>
In-Reply-To: <29254.patch.c71fd768225b@nixpkgs.nixlore.dev>
References: <29254@nixpkgs.nixlore.dev> <29254.patch.c71fd768225b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29254#discussion_r139231644
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/valgrind/default.nix b/pkgs/development/tools/analysis/valgrind/default.nix
> @@ -18,7 +18,15 @@ stdenv.mkDerivation rec {
> 
>    enableParallelBuilding = true;
> 
> -  patches = stdenv.lib.optionals (stdenv.isDarwin) [ ./valgrind-bzero.patch ];
> +  preConfigure = stdenv.lib.optionalString stdenv.isDarwin (
> +    let OSRELEASE = ''
> +      $(awk -F '"' '/#define OSRELEASE/{ print $2 }' \
> +      <${xnu}/Library/Frameworks/Kernel.framework/Headers/libkern/version.h)'';

we should add something for this to the xnu drv
