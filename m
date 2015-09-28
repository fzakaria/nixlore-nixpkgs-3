From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt5: add missing mesa include dir
Date: Mon, 28 Sep 2015 06:02:05 +0000
Message-ID: <10103.c143647093@nixpkgs.nixlore.dev>
In-Reply-To: <10103@nixpkgs.nixlore.dev>
References: <10103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10103#issuecomment-143647093
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

did this broke something (partial listing from Travis):

Auto-merging pkgs/top-level/all-packages.nix

trace: `kde4.networkmanagement' is replaced by`kde4.plasma-nm', please
update your configuration

error: while querying the derivation named ‘khotkeys-5.4.1’:

while evaluating the attribute ‘nativeBuildInputs’ of the derivation
‘khotkeys-5.4.1’ at
/home/travis/.nox/nixpkgs/pkgs/desktops/plasma-5.4/default.nix:27:7:

while evaluating the attribute ‘nativeBuildInputs’ of the derivation
‘plasma-workspace-5.4.1’ at
/home/travis/.nox/nixpkgs/pkgs/desktops/plasma-5.4/default.nix:27:7:

while evaluating ‘callPackageWith’ at
/home/travis/.nox/nixpkgs/lib/customisation.nix:93:35, called from
/home/travis/.nox/nixpkgs/pkgs/top-level/all-packages.nix:7937:19:

while evaluating ‘makeOverridable’ at
/home/travis/.nox/nixpkgs/lib/customisation.nix:54:24, called from
/home/travis/.nox/nixpkgs/lib/customisation.nix:97:8:

while evaluating anonymous function at
/home/travis/.nox/nixpkgs/pkgs/development/libraries/libdbusmenu-qt/qt-5.5.nix:1:1,
called from /home/travis/.nox/nixpkgs/lib/customisation.nix:56:12:

while evaluating ‘mkDerivation’ at
/home/travis/.nox/nixpkgs/pkgs/stdenv/generic/default.nix:91:5, called
from
/home/travis/.nox/nixpkgs/pkgs/development/libraries/libdbusmenu-qt/qt-5.5.nix:3:1:

while evaluating ‘licenseAllowed’ at
/home/travis/.nox/nixpkgs/pkgs/stdenv/generic/default.nix:128:24, called
from /home/travis/.nox/nixpkgs/pkgs/stdenv/generic/default.nix:147:14:

while evaluating the attribute ‘meta.platforms’ at
/home/travis/.nox/nixpkgs/pkgs/development/libraries/libdbusmenu-qt/qt-5.5.nix:21:28:

undefined variable ‘qt5’ at
/home/travis/.nox/nixpkgs/pkgs/development/libraries/libdbusmenu-qt/qt-5.5.nix:21:14

Traceback (most recent call last):
