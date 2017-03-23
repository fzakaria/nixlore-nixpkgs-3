From: "PierreR" <PierreR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: callCabal2nix is failing
Date: Thu, 23 Mar 2017 17:27:56 +0000
Message-ID: <24245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24245
X-GitHub-Login: PierreR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
haskell `callCabal2nix` is failing with :
```
error: string ‘/nix/store/3ibw2qzxknyjd30zlw0l5yikwla6yivr-language-puppet-22d8fb4ee0ad833ca2f0790e3c473e7e49424232-src’ cannot refer to other paths, at /home/vagrant/projects/cicd/nixpkgs/pkgs/development/haskell-modules/default.nix:92:25
(use ‘--show-trace’ to show detailed location information)
```
### Steps to reproduce

Use this command line:
→ nix-shell release.nix -I nixpkgs=/home/vagrant/projects/cicd/nixpkgs

Using the following release.nix file:
```
with import <nixpkgs> { };
let
  language-puppet_git = pkgs.haskellPackages.callCabal2nix "language-puppet" (pkgs.fetchFromGitHub {
    owner  = "bartavelle";
    repo   = "language-puppet";
    rev    = "22d8fb4ee0ad833ca2f0790e3c473e7e49424232";
    sha256 = "1llzhf48r30qnanaay6r6mdvq4pw0ba200pl0pfagfg2kja54a9v";
  }) {};
  henv = pkgs.haskellPackages.ghcWithPackages (p: with p; [language-puppet_git ]);
in
pkgs.stdenv.mkDerivation {
  name = "build-env";
  buildInputs = [ henv ];
}
```
nixpkgs is pointing to the current master at c2b9b8031f302d936ed798c716eecd01ae270f8b

But I would guest it is failing from https://github.com/NixOS/nixpkgs/pull/23880

## Technical details

* System: nixos 17.03beta582.1e8c017
* Nix version: nix-env (Nix) 1.11.8
* Nixpkgs version: already failing in:
```
{
  "url": "https://github.com/NixOS/nixpkgs.git",
  "rev": "fff8cc79df5aa26e935f8ee30c06ef79368ad5dc",
  "date": "2017-03-20T19:03:20+01:00",
  "sha256": "0jlnx75zri3gblzxb0jibllqclki0ykwn8d9zsp5p8yzyvn70j44",
  "fetchSubmodules": true
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24245
