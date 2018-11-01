From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add licenses
Date: Thu, 01 Nov 2018 21:10:58 +0000
Message-ID: <49614.rc230200318@nixpkgs.nixlore.dev>
In-Reply-To: <49614.patch.ba9d6b673ab4@nixpkgs.nixlore.dev>
References: <49614@nixpkgs.nixlore.dev> <49614.patch.ba9d6b673ab4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49614#discussion_r230200318
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/incrtcl/default.nix b/pkgs/development/libraries/incrtcl/default.nix
> @@ -22,9 +22,10 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  meta = {
> +  meta = with stdenv.lib; {
>      homepage = http://incrtcl.sourceforge.net/;
>      description = "Object Oriented Enhancements for Tcl/Tk";
> -    platforms = stdenv.lib.platforms.unix;
> +    platforms = platforms.unix;
> +    license = licenses.bsd0;

The wording in [license.terms](https://core.tcl.tk/itcl/artifact/4118a6307945b2f9) actually matches the [TCL/TK license](https://spdx.org/licenses/TCL.html) (which is BSD-style) and we have `licenses.tcltk`
