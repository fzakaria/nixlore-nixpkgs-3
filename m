From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get rid of composableDerivation
Date: Thu, 31 Aug 2017 14:25:49 +0000
Message-ID: <18763.c326312063@nixpkgs.nixlore.dev>
In-Reply-To: <18763@nixpkgs.nixlore.dev>
References: <18763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18763#issuecomment-326312063
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is almost done:

```
pkgs/applications/editors/vim/configurable.nix:, composableDerivation, writeText, lib, config, glib, gtk2, gtk3, python, perl, tcl, ruby
pkgs/applications/editors/vim/configurable.nix:  inherit (args.composableDerivation) composableDerivation edf;
pkgs/applications/editors/vim/configurable.nix:composableDerivation {
pkgs/applications/editors/vim/qvim.nix:, composableDerivation, lib, config, python, perl, tcl, ruby, qt4
pkgs/applications/editors/vim/qvim.nix:let inherit (args.composableDerivation) composableDerivation edf; in
pkgs/applications/editors/vim/qvim.nix:composableDerivation {
pkgs/development/interpreters/php/default.nix:{ lib, stdenv, fetchurl, composableDerivation, autoconf, automake, flex, bison
pkgs/development/interpreters/php/default.nix:    in composableDerivation.composableDerivation {} (fixed: {
pkgs/development/libraries/fltk/default.nix:{ stdenv, composableDerivation, fetchurl, pkgconfig, xlibsWrapper, inputproto, libXi
pkgs/development/libraries/fltk/default.nix:let inherit (composableDerivation) edf; in
pkgs/development/libraries/fltk/default.nix:composableDerivation.composableDerivation {} {
pkgs/development/libraries/postgis/default.nix:args@{fetchurl, composableDerivation, stdenv, perl, libxml2, postgresql, geos, proj, flex, gdal, json_c, pkgconfig, file, ...}:
pkgs/development/libraries/postgis/default.nix:  pgDerivationBase = composableDerivation.composableDerivation {} ( fix :
```
