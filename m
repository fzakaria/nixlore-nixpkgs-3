From: "skyvine" <skyvine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Qt Creator can't locate Qt libraries
Date: Mon, 06 Mar 2017 19:14:13 +0000
Message-ID: <23562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23562
X-GitHub-Login: skyvine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When I try to run a Qt project it complains about linker errors:

```
:-1: error: cannot find -lQt5Widgets
:-1: error: cannot find -lQt5Gui
:-1: error: cannot find -lQt5Core
:-1: error: collect2: error: ld returned 1 exit status
```
This issue can be resolved by manually adding `LIBS += -L/nix/store/${qtbase-hash-code}-qtbase-${qtbase-version}/lib` to the .pro file, but this should not be necessary.

### Steps to reproduce
1. Add `qtcreator` and `qt5Full` to your packages and run `nixos-rebuild switch`.
2. Create a new QtWidgets project in QtCreator
3. Accept all of the default options (with the Desktop kit)
4. Attempt to run the project

My QtCreator hash is `b5lx1df8y5z8ing4f8fgf0gs777jq7m3` and my Qt5 hash is `zcrx213vn6vrwrvp8j26xk7a3wmikky1`.

## Technical details

* System: `NixOS 16.09.1803.40de598 (Flounder)`
* Nix version: `nix-env (Nix) 1.11.6`
* Nixpkgs version: `"16.09.1803.40de598"`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23562
