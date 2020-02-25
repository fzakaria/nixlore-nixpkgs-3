From: "tgunnoe" <tgunnoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter: init 1.12.13+hotfix.8
Date: Tue, 25 Feb 2020 20:35:16 +0000
Message-ID: <76420.c591055685@nixpkgs.nixlore.dev>
In-Reply-To: <76420@nixpkgs.nixlore.dev>
References: <76420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76420#issuecomment-591055685
X-GitHub-Login: tgunnoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's what I did in order to get everything working, based off of the hello-world repository above. I'm also using the beta version in on the `flutter-init` branch for web support. I had trouble selecting the beta until I cloned the repo and looked at the package calls and how they were used.
`shell.nix`
```
{ pkgs ? import <nixpkgs> {} }:

let
  flutter = (import (builtins.fetchTarball
    "https://github.com/babariviere/nixpkgs/archive/flutter-init.tar.gz") {}).flutterPackages.beta;
in pkgs.mkShell {
  buildInputs = [ flutter ];

  LD_LIBRARY_PATH = with pkgs; lib.makeLibraryPath [
    alsaLib
    expat
    libpulseaudio
    libGL
    libuuid
    libvirt
    llvmPackages.bintools
    nss
    nspr
    qt5.full
    xorg.libX11
    xorg.libxcb
    xorg.libXcomposite
    xorg.libXcursor
    xorg.libXdamage
    xorg.libXext
    xorg.libXfixes
    xorg.libXi
    xorg.libXrender
    xorg.libXtst
  ];
}
```
LD_LIBRARY_PATH needs to be manually set for the emulator until they can be included in the PR.
