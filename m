From: "s1lvester" <s1lvester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [gnome3] DejaDup missing
Date: Wed, 17 Aug 2016 08:43:49 +0000
Message-ID: <17763.c240350588@nixpkgs.nixlore.dev>
In-Reply-To: <17763@nixpkgs.nixlore.dev>
References: <17763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17763#issuecomment-240350588
X-GitHub-Login: s1lvester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a first try at an nix expression, unfortunately it doesn't compile because vala doesn't seem to support libsecret apis

``` nix
{ stdenv, fetchurl, cmake, pkgconfig, vala, 
  gettext, gnome3, libnotify, intltool, itstool, 
  glib, gtk3, packagekit, libsecret, ... }:

stdenv.mkDerivation rec {
  name = "dejadup-${version}";
  version = "34.2"; 

  src = fetchurl {
    url = "https://launchpad.net/deja-dup/34/34.2/+download/deja-dup-34.2.tar.xz";
    sha256 = "ff30732f28233e2422d069f1769a725d4a39c91a279c3bf885c4162fd85818bb";
  };

  doCheck = true;
  buildInputs = [ cmake pkgconfig vala gettext libnotify 
                  gnome3.libpeas intltool itstool glib gtk3 
                  packagekit libsecret ];

  meta = {
    description = "Déjà Dup is a simple backup tool. It hides the complexity of backing up the Right Way (encrypted, off-site, and regular) and uses duplicity as the backend.";
    homepage = "https://launchpad.net/deja-dup";
    license = stdenv.lib.licenses.gpl3;
    maintainers = with stdenv.lib.maintainers; [ s1lvester ];
    platforms = with stdenv.lib.platforms; linux;
  };
}
```
