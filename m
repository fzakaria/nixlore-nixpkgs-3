From: "woehr" <woehr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Haskell: tasty-ant-xml is broken with ghc7103
Date: Fri, 20 Jan 2017 19:29:09 +0000
Message-ID: <22008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22008
X-GitHub-Login: woehr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When trying to build tasty-ant-xml, the following error is reported.
```
Configuring tasty-ant-xml-1.0.4...
Setup: At least the following dependencies are missing:
directory >=1.2.6.2, filepath >=1.4.1.0
builder for ‘/nix/store/9c37m8ffxmplxgg2in95gcwli758vs1z-tasty-ant-xml-1.0.4.drv’ failed with exit code 1
```
### Steps to reproduce
```
nix-env -i -A haskell.packages.ghc7103.tasty-ant-xml -f <nixpkgs>
```
## Technical details

* System: Arch Linux (`uname -r` -> 4.8.13-1-ARCH)
* Nix version: nix-env (Nix) 1.11.6
* Nixpkgs version: "17.03pre-git" (commit 305e3e27b6a5346d24fd8cdbf71667245707bbb0)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22008
