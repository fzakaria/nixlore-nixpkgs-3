From: "rardiol" <rardiol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Scidavis
Date: Sat, 01 Oct 2016 16:02:19 +0000
Message-ID: <17978.rc81452520@nixpkgs.nixlore.dev>
In-Reply-To: <17978.rc81451152@nixpkgs.nixlore.dev>
References: <17978@nixpkgs.nixlore.dev> <17978.rc81451152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17978#discussion_r81452520
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/scidavis/default.nix b/pkgs/applications/science/math/scidavis/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  installFlags = "INSTALL_ROOT=$(out)";
> +
> +  postInstall = "mv $out/usr/* $out";
> +
> +  buildInputs = [
> +     qwt gsl muparser qt4 zlib qmake4Hook qwtPlot3D
> +     python2Packages.python python2Packages.sip python2Packages.pyqt4 #Support for python

I copied from gnome-tweak-tool and now it SIGSEGV at startup:

```
{stdenv, fetchurl, qwt, gsl, qwtPlot3D, muparser, zlib, qt4, qmake4Hook, python2Packages
}:

let
  python = python2Packages.python.withPackages ( ps: with ps; [ sip pyqt4 ]); #Support for python
in stdenv.mkDerivation rec {
  version = "1.14";
  name = "scidavis-${version}";

  src = fetchurl {
    url = "mirror://sourceforge/project/scidavis/SciDAVis/${version}/scidavis-${version}.tar.gz";
    sha256 = "0904dfz0ijgqvx216wy7qic2hhnm0inkmwi9484d1517sb0bdz55";
  };

  qmakeFlags = "CONFIG+=python";

  installFlags = "INSTALL_ROOT=$(out)";

  postInstall = "mv $out/usr/* $out";

  buildInputs = [
     qwt gsl muparser qt4 zlib qmake4Hook qwtPlot3D
     python
  ];

  meta = with stdenv.lib; {
    homepage = http://scidavis.sourceforge.net/;
    description = "A free application for Scientific Data Analysis and Visualization";
    license = licenses.gpl2Plus;
    platforms = platforms.all;
  };
}

```
