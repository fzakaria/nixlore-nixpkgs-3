From: "alexherbo2" <alexherbo2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update surf package
Date: Fri, 23 Oct 2020 01:59:49 +0000
Message-ID: <81629.c714859418@nixpkgs.nixlore.dev>
In-Reply-To: <81629@nixpkgs.nixlore.dev>
References: <81629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81629#issuecomment-714859418
X-GitHub-Login: alexherbo2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 Thanks!  Since the time, I had my own version:

**Terminal**
``` sh
cd /etc/nixos/pkgs/applications/networking/browsers/surf
nix-build-nixpkgs
```
[`/etc/nixos/pkgs/applications/networking/browsers/surf/default.nix`]
``` nix
# surf
# https://surf.suckless.org
# https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/browsers/surf/default.nix

{ lib, stdenv, fetchgit
, pkg-config, wrapGAppsHook
, glib, glib-networking, gsettings-desktop-schemas, libsoup, webkitgtk, gcr
, xorg, dmenu, findutils, gnused, coreutils
, patches ? null
}:

stdenv.mkDerivation rec {
  name = "surf";

  src = fetchgit {
    url = https://git.suckless.org/surf;
    rev = "d068a3878b6b9f2841a49cd7948cdf9d62b55585";
    sha256 = "0pjsv2q8c74sdmqsalym8wa2lv55lj4pd36miam5wd12769xw68m";
  };

  nativeBuildInputs = [ pkg-config wrapGAppsHook ];
  buildInputs = [ glib glib-networking gsettings-desktop-schemas libsoup webkitgtk gcr ];

  inherit patches;

  installFlags = [ "PREFIX=$(out)" ];

  # Add run-time dependencies to PATH.  Append them to PATH, so the user can
  # override the dependencies with their own PATH.
  preFixup = let
    depsPath = lib.makeBinPath [ xorg.xprop dmenu findutils gnused coreutils ];
  in ''
    gappsWrapperArgs+=(
      --suffix PATH : ${depsPath}
    )
  '';

  meta = with stdenv.lib; {
    description = "A simple web browser based on WebKitGTK";
    longDescription = ''
      surf is a simple web browser based on WebKitGTK.
      It is able to display websites and follow links.
      It supports the XEmbed protocol which makes it possible to embed it in another application.
      Furthermore, one can point surf to another URI by setting its XProperties.
    '';
    homepage = https://surf.suckless.org;
    license = licenses.mit;
    maintainers = with maintainers; [ alexherbo2 ];
    platforms = webkitgtk.meta.platforms;
  };
}
```
[`/etc/nixos/pkgs/applications/networking/browsers/surf/default.nix`]: https://github.com/alexherbo2/configuration/raw/master/etc/nixos/pkgs/applications/networking/browsers/surf/default.nix

[`~/.local/bin/nix-build-nixpkgs`]
``` sh
#!/bin/sh

nix-build --expr '
  with import <nixpkgs> {};
  callPackage ./default.nix {}
'
```
[`~/.local/bin/nix-build-nixpkgs`]: https://github.com/alexherbo2/configuration/raw/master/bin/nix-build-nixpkgs
