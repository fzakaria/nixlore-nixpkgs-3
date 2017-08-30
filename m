From: "olejorgenb" <olejorgenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: BOINC client package: please add to client the UI manager
Date: Wed, 30 Aug 2017 16:15:02 +0000
Message-ID: <13987.c326041851@nixpkgs.nixlore.dev>
In-Reply-To: <13987@nixpkgs.nixlore.dev>
References: <13987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13987#issuecomment-326041851
X-GitHub-Login: olejorgenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

    diff --git a/pkgs/applications/science/misc/boinc/default.nix b/pkgs/applications/science/misc/boinc/default.nix
    index 716d6d9687..2b114d3139 100644
    --- a/pkgs/applications/science/misc/boinc/default.nix
    +++ b/pkgs/applications/science/misc/boinc/default.nix
    @@ -1,6 +1,7 @@
     { fetchFromGitHub, stdenv, autoconf, automake, pkgconfig, m4, curl,
    -mesa, libXmu, libXi, freeglut, libjpeg, libtool, wxGTK, xcbutil,
    -sqlite, gtk2, patchelf, libXScrnSaver, libnotify, libX11, libxcb }:
    +mesa, libXmu, libXi, freeglut, libjpeg, libtool, wxGTK30, xcbutil,
    +sqlite, gtk3, patchelf, libXScrnSaver, libnotify, libX11, libxcb, 
    +zlib }:
     
     let
       majorVersion = "7.8";
    @@ -22,8 +23,9 @@ stdenv.mkDerivation rec {
       nativeBuildInputs = [ libtool automake autoconf m4 pkgconfig ];
     
       buildInputs = [
    -    curl mesa libXmu libXi freeglut libjpeg wxGTK sqlite gtk2 libXScrnSaver
    -    libnotify patchelf libX11 libxcb xcbutil
    +    curl mesa libXmu libXi freeglut libjpeg sqlite gtk3 libXScrnSaver
    +    libnotify patchelf libX11 libxcb xcbutil zlib
    +    (wxGTK30.override { withWebKit = true; withGtk2 = false; })
       ];
     
       NIX_LDFLAGS = "-lX11";

Builds on 96457d26dded05bcba8e9fbb9bf0255596654aab but I haven't managed to use the gui manager to contorl to the boinc _system service_ (haven't tried running the service as myself)

https://boinc.berkeley.edu/wiki/Controlling_BOINC_remotely#Local_access
