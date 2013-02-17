From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xfce refactoring and update
Date: Sun, 17 Feb 2013 21:18:51 +0000
Message-ID: <296.c13696539@nixpkgs.nixlore.dev>
In-Reply-To: <296@nixpkgs.nixlore.dev>
References: <296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296#issuecomment-13696539
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(follow-up from 9abff7a discussion)
OK, I see the expressions were a bit over-engineered -- we're likely never to maintain more Xfce versions for a long time and then also `fetchXfce` gives little benefit. I plan the following style, please comment if you see some problem with it.
``` nix
{ stdenv, fetchurl, pkgconfig, intltool, URI, glib, gtk, libxfce4ui, libxfce4util }:

stdenv.mkDerivation rec {
  p_name  = "exo";
  ver_maj = "0.10";
  ver_min = "2";

  src = fetchurl {
    url = "mirror://xfce/src/core/${p_name}/${ver_maj}/${name}.tar.bz2";
    sha256 = "1kknxiz703q4snmry65ajm26jwjslbgpzdal6bd090m3z25q51dk";
  };
  name = "${p_name}-${ver_maj}.${ver_min}";

  buildInputs = [ pkgconfig intltool URI glib gtk libxfce4ui libxfce4util ];

  preFixup = "rm $out/share/icons/hicolor/icon-theme.cache";

  meta = {
    homepage = "http://www.xfce.org/projects/${p_name}";
    description = "Application library for the Xfce desktop environment";
    license = "GPLv2+";
  };
}
```
I'm planning to wait a few days (for discussion), then rewrite it (leaving 4.10 only) and create a pull request against **master**, right? I've found no problems that aren't already present in the master version of Xfce.
