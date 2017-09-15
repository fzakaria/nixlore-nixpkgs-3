From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valgrind: Fix darwin build
Date: Fri, 15 Sep 2017 23:04:58 +0000
Message-ID: <29254.rc139266297@nixpkgs.nixlore.dev>
In-Reply-To: <29254.rc139231644@nixpkgs.nixlore.dev>
References: <29254@nixpkgs.nixlore.dev> <29254.rc139231644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29254#discussion_r139266297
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

Yeah, first I was thinking about an attribute on xnu, but that could easily get out of sync. Adding a it to [nix-support](https://github.com/LnL7/nixpkgs/commit/2af109b281bf60a433f6e4ed8b30be823efdbbc3) is the nicest alternative I could come up with, but that would be a mass-rebuild.
