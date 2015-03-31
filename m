From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gtk+ fails to build on darwin
Date: Tue, 31 Mar 2015 17:39:19 +0000
Message-ID: <7078.c88182998@nixpkgs.nixlore.dev>
In-Reply-To: <7078@nixpkgs.nixlore.dev>
References: <7078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7078#issuecomment-88182998
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not enough information, What major version of gtk+ are you referring to, 2 or 3 (this probably affects both though).

I believe it is missing libXi, which is the cause for this error (part of xinput), it is only propagated on Linux.  For reference here are the gentoo ebuilds:
http://data.gpo.zugaina.org/gentoo/x11-libs/gtk+/gtk+-3.14.10.ebuild
http://data.gpo.zugaina.org/gentoo/x11-libs/gtk+/gtk+-2.24.27-r1.ebuild

https://github.com/NixOS/nixpkgs/tree/master/pkgs/development/libraries/gtk+/

The `x11` build input is an alias for `xlibsWrapper` which only pulls in some of the Xorg libraries, it appears to be missing several though including libXi.
https://github.com/NixOS/nixpkgs/blob/146eb665d0fd660260992b7730ddab9af5801239/pkgs/top-level/all-packages.nix#L7745L7751

It may also/alternatively need `inputproto` which contains the Xorg-Xinput header files:
http://cgit.freedesktop.org/xorg/proto/inputproto/tree/

@vcunat
