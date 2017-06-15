From: "brittAnderson" <brittAnderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How to use fontconfig in a derivation?
Date: Thu, 15 Jun 2017 02:15:40 +0000
Message-ID: <26586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26586
X-GitHub-Login: brittAnderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
To use some functions of the psychopy python library it is also necessary to use pyglet and to have access to the fonts. This fails for me. Is there a way to fix by exporting a fontconfig file?

### Steps to reproduce
Minimal:
```
nix-shell --pure -p python -p pkgs.pythonPackages.pyglet 
python
import pyglet
pyglet.lib.load_library('fontconfig')
```
Actual use:
I run nix-shell with the following default.nix:
```
with import <nixpkgs> {};

(let
  psychopy = pkgs.pythonPackages.buildPythonPackage rec {
       name = "psychopy-${version}";
       version = "1.85.1";

       src = pkgs.fetchurl{
         url = "https://github.com/psychopy/psychopy/archive/1.85.1.tar.gz";
         sha256 = "d6a487bd8617ec68c7e56b6a7a855f3fd19e12282463025ae209fbc68fcb34b5";
       };

       buildInputs = [pkgs.pythonPackages.configobj];
       propagatedBuildInputs = [pkgs.pythonPackages.configobj];
       
       meta = {
         homepage = "https://github.com/psychopy/psychopy/releases";
       };
  };		

 in  pkgs.python.buildEnv.override rec {
extraLibs = with pkgs.pythonPackages; [fontconfig python configobj numpy scipy matplotlib pandas pyopengl pyglet pillow psychopy];
}
).env
```
then
```
cd ./result/lib/python2.7/site-packages/psychopy/demos//coder/stimuli/
python dots.py
```
N.B. The library seems to work as `python face_jpg.py` works fine.

## Technical details

* System: nixos unstable
* nix-env (Nix) 1.11.9
* Nixpkgs version: "17.09pre107928.65477dcd34"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26586
