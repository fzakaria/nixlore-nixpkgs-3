From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wikidpad package (WIP)
Date: Sun, 17 Mar 2019 21:54:48 +0000
Message-ID: <55681.c473718865@nixpkgs.nixlore.dev>
In-Reply-To: <55681@nixpkgs.nixlore.dev>
References: <55681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55681#issuecomment-473718865
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
#References
# http://trac.wikidpad2.webfactional.com/wiki/InstallLinux

#TODO webkit
{pkgs, stdenv, lib, writeShellScriptBin, fetchFromGitHub, python27, withWebKit ? false}:
let
  fetchGitHubJSON = file: fetchFromGitHub { inherit (lib.importJSON ./wikidpad.json) owner repo rev sha256; };
in

let
  # nix-shell -p nix-prefetch-github --run 'nix-prefetch-github WikidPad WikidPad --rev WikidPad-2-3-beta13_01 > wikidpad.json'
  src = fetchGitHubJSON ./wikidpad.json;

  mkExe = python: writeShellScriptBin "wikidpad" ''
    cd ${src}
    ${python}/bin/python ${src}/WikidPad.py
    '';

  #TODO doesnt work
  webkitgtk' = (pkgs.webkitgtk.override { gtk2 = pkgs.gtk2; enableGtk2Plugins = true; }).overrideAttrs (a: { buildInputs = a.buildInputs ++ [ pkgs.cairo ]; });
  pywebkitgtk' = p: (p.pywebkitgtk.override { pkgs = pkgs // { webkitgtk24x-gtk2 = null; }; }).overrideAttrs (a: { buildInputs = a.buildInputs ++ [ webkitgtk' ]; });

  wikidpad = mkExe (python27.withPackages (p: with p; [ wxPython ] ++ (lib.optional withWebKit [ pygtk (pywebkitgtk' p) ])));
in
  stdenv.mkDerivation rec {
    name = "wikidpad-${version}";
    version = "WikidPad-2-3-beta13_01";

    phases = [ "installPhase" ];

    installPhase = ''
      mkdir -p "$out/bin"
      cp ${wikidpad}/bin/wikidpad "$out/bin"
      '';
    }
```
