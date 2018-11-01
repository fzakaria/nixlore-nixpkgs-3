From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add licenses
Date: Thu, 01 Nov 2018 22:28:23 +0000
Message-ID: <49614.rc230220446@nixpkgs.nixlore.dev>
In-Reply-To: <49614.rc230200318@nixpkgs.nixlore.dev>
References: <49614@nixpkgs.nixlore.dev> <49614.rc230200318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49614#discussion_r230220446
X-GitHub-Login: markuskowa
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

The take away for today: (1) developers are not always precise with their license (they say BSD license in the header). (2) There's a large amount of BSD license variants out there :)
Thanks for spotting it.
