From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valgrind: Fix darwin build
Date: Fri, 15 Sep 2017 23:14:54 +0000
Message-ID: <29254.rc139267223@nixpkgs.nixlore.dev>
In-Reply-To: <29254.rc139231644@nixpkgs.nixlore.dev>
References: <29254@nixpkgs.nixlore.dev> <29254.rc139231644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29254#discussion_r139267223
X-GitHub-Login: knedlsepp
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

This also seems like a fine solution. 
Just to get an even broader view on the issue I'd like to mention that there also was an idea to replace `uname` itself: https://github.com/NixOS/nixpkgs/pull/25240
