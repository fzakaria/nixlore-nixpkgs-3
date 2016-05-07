From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: diffoscope: rpm build failure
Date: Sat, 07 May 2016 14:36:29 +0000
Message-ID: <15287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15287
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

diffoscope's custom rpm version fails to build, because it can't find it's python3 library. The current rpm expression contains a hack for this, which apparently stopped working at some point (maybe because of 3.4 vs 3.4.4?)

https://github.com/NixOS/nixpkgs/blame/72acb24c1fd4ddb2c9eb765d4b19f8ac19562ff4/pkgs/tools/package-management/rpm/default.nix#L23

cc @dezgeg @mornfall @copumpkin
### Steps to reproduce

`nix-build "<nixpkgs>" -A diffoscope`
```
...
checking for library containing Py_Main... no
configure: error: missing python library
builder for ‘/nix/store/flidxdicdg02s3jf656g4yph4i8k1q29-rpm-4.12.0.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/sipy1lafpqq2zjvjk7853x9p686khhay-diffoscope-52.drv’: 1 dependencies couldn't be built                                                              
```
## Technical details
- System: 16.09-pre-2afb53c6e9384acf (Flounder)
- Nix version: 1.11.2
- Nixpkgs version: 16.09-pre-b3a6cd525986d434

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15287
