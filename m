From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package setup hooks are not run in an overriden derivation for added buildInputs
Date: Tue, 16 Aug 2016 11:30:10 +0000
Message-ID: <17732.c240076130@nixpkgs.nixlore.dev>
In-Reply-To: <17732@nixpkgs.nixlore.dev>
References: <17732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17732#issuecomment-240076130
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
{ pkgs ? import <nixpkgs> {} }:
let
  old = pkgs.stdenv.mkDerivation {
    name = "blah";
    unpackPhase = "echo dummy";
    buildInputs = with pkgs; [ perl ];
    installPhase = "touch $out ; export | grep -Ev 'installPhase=|preFixup=' | grep PERL5LIB";
  };
  new = pkgs.stdenv.lib.overrideDerivation old (oldAttrs: {
    nativeBuildInputs = oldAttrs.nativeBuildInputs ++ (with pkgs; [ glib gsettings_desktop_schemas ]);
    preFixup = "export | grep -Ev 'installPhase=|preFixup=' | grep GSETTINGS_SCHEMAS_PATH";
  });
in new
```
```
these derivations will be built:
  /nix/store/vhkj8wcv4g704xmka7ksjw9bhdfyqihx-blah.drv
building path(s) ‘/nix/store/jd00n1dj46q5affvwngc64wpd1miila9-blah’
unpacking sources
dummy
patching sources
configuring
no configure script, doing nothing
building
no Makefile, doing nothing
glibPreInstallPhase
installing
declare -x PERL5LIB="/nix/store/xlqafmhfnzwg0c77ns8m41k2vn1frqz3-perl-5.22.2/lib/perl5/site_perl"
glibPreFixupPhase
post-installation fixup
declare -x GSETTINGS_SCHEMAS_PATH="/nix/store/mn24ynlx0ir0mjz54vq68kqa4prxkhr8-gsettings-desktop-schemas-3.20.0/share/gsettings-schemas/gsettings-desktop-schemas-3.20.0"
shrinking RPATHs of ELF executables and libraries in /nix/store/jd00n1dj46q5affvwngc64wpd1miila9-blah
patching script interpreter paths in /nix/store/jd00n1dj46q5affvwngc64wpd1miila9-blah
/nix/store/jd00n1dj46q5affvwngc64wpd1miila9-blah
```
That's because of an awful wart in our stdenv where `buildInputs` are actually named `nativeBuildInputs` internally and vice versa. When you use `overrideDerivation` you override a raw derivation after all pre-processing and changes -- so, with internals exposed. See https://github.com/NixOS/nixpkgs/issues/4855.
