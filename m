From: "ToxicFrog" <ToxicFrog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python27Packages.pillow doesn't include header files
Date: Sat, 13 May 2017 17:15:51 +0000
Message-ID: <25764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25764
X-GitHub-Login: ToxicFrog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Pillow is meant to come with both py/pyc files for use from python, and .h files for python-friendly use from C. However, the pillow package in Nixpkgs doesn't include the header files. This makes it impossible to build things like minecraft-overviewer that call PIL from C as well as from python.

### Steps to reproduce
Instantiate pillow (using, e.g., `nix-shell -p python27Packages.pillow`)
```
$ find /nix/store -name Imaging.h
$
```
This nixpkgs derivation for pillow looks reasonable to me, but I don't know much about buildPythonPackage.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25764
