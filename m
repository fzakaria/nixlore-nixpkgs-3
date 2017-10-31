From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python 3.6 tensorflowWithCuda cannot be imported due to being unable to find libcublas.so.8.0
Date: Tue, 31 Oct 2017 07:33:56 +0000
Message-ID: <31027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31027
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When importing `import tensorflow as tf` in Python 36:
```
ImportError: libcublas.so.8.0: cannot open shared object file: No such file or directory
```
It does work in 17.03 python 35 (I later pinned to 17.03 channel and use python35).
```
{
  pkgs ? import <nixpkgs> {}
}:
  with pkgs;
  python36Packages.buildPythonApplication {
    name = "tensorstuff";
    buildInputs =  (with python36Packages; [
      tensorflowWithCuda
    ]);
  }
```
## Technical details

* System: 17.09.git.8fefa85
* Nix version: nix-env (Nix) 1.11.15
* Nixpkgs version: "17.09.git.8fefa85f5c"
* Sandboxing enabled: build-use-sandbox = true

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31027
