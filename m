From: "AttilaVM" <AttilaVM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PythonMagick can't be imported after installation.
Date: Thu, 12 Oct 2017 17:09:36 +0000
Message-ID: <30357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30357
X-GitHub-Login: AttilaVM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Even so  PythonMagick is installed it can not be imported as a module.

### Steps to reproduce

My default.nix:
```
with import <nixpkgs> {};

stdenv.mkDerivation rec {
  name = "multiscale";
  shellHook = ''
    echo -e "\e[32mMultiscale envioronment  \e[0m"
'';
  env = buildEnv { name = name; paths = buildInputs; };
  buildInputs = [
    git
    pythonmagick
    imagemagick
    (python35.withPackages (pkgs:
      [ pkgs.docopt
        pkgs.magic
  ]))
  ];
}

```
Type _nix-shell_ command in the directory, where the default.nix resides.

Open a python3.5 console and type

`import PythonMagick`

which will lead to the following error:
```
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
ImportError: No module named 'PythonMagick'
```
I know that PythonMagick was installed like an application instead of a library however this is the only way to install it.

## Technical details

* System:  17.03.1904.09b9f7e7c4 (Gorilla)
* Nix version:   1.11.14
* Nixpkgs version: 18.03pre117581.9b177399c4
* Sandboxing enabled: True

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30357
