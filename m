From: "tolstikh" <tolstikh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot have OpenCV binding for python 2 and python 3 active at the same time
Date: Thu, 23 Aug 2018 15:34:34 +0000
Message-ID: <45506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45506
X-GitHub-Login: tolstikh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I would like to have python bindings accessible to Python 2 and Python3 at the same time.

I can make the bindings work in Python 2 and Python 3 individually, but not at the same time.

### Steps to reproduce
expression:
```
with import <nixpkgs> {};
stdenv.mkDerivation rec {
  name = "env";
  env = buildEnv { name = name; paths = buildInputs; };
  buildInputs = [
    python27
    python27Packages.opencv3
    python36
    python36Packages.opencv3
  ];
}
```
then run
```
$ nix-shell
[nix-shell:~/env]$ python2 -c "import cv2"
Traceback (most recent call last):
  File "<string>", line 1, in <module>
ImportError: No module named cv2
[nix-shell:~/env]$ python3 -c "import cv2"
[nix-shell:~/env]$
```
## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.0-32-generic, Ubuntu, 16.04.5 LTS (Xenial Xerus)`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(user): `"nixpkgs-18.09pre147772.d1ae60cbad7"`
 - nixpkgs: `/home/user/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/45506
