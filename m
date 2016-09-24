From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Android SDK packages could contain JARs with sources
Date: Sat, 24 Sep 2016 10:22:26 +0000
Message-ID: <18918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18918
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Currently, our Android SDK derivations contain only binary files. This is unfortunate during development, when one wants to jump to a definition of a particular symbol in the SDK and it is not found.

For comparison, ArchLinux is doing this in their `android-sources-##` packages, e.g. https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=android-sources-16:

``` bash
source=("http://dl-ssl.google.com/android/repository/sources-16_r02.zip")

mkdir -p "${pkgdir}/opt/android-sdk/sources/"
mv "${srcdir}/src" "${pkgdir}/opt/android-sdk/sources/android-16"
```
## Technical details
- System: 16.09pre-git (Flounder)
- Nix version: nix-env (Nix) 1.11.4
- Nixpkgs version: "16.09beta335.7617e7e"

---

/cc @svanderburg @taku0

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18918
