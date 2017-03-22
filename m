From: "xvapx" <xvapx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pyqt5 built with qt5.8 can't find or load the plugin xcb
Date: Wed, 22 Mar 2017 00:37:05 +0000
Message-ID: <24189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24189
X-GitHub-Login: xvapx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I'm building tribler 7.0.0-beta with pyqt5. 
If I build pyqt5 with 
`pkgs.libsForQt57.callPackage ../development/python-modules/pyqt/5.x.nix` 
it does work without a problem, but if I try to build it with 
`pkgs.libsForQt5.callPackage ../development/python-modules/pyqt/5.x.nix` 
,wich uses qt5.8, I get 
`This application failed to start because it could not find or load the Qt platform plugin "xcb"
in "".
Available platform plugins are: minimal, offscreen, xcb, vnc.`

### Steps to reproduce

Build [this tribler](https://github.com/xvapx/nixpkgs/commit/31710783f79226a0f34ca17178efa6ae39274346), run it, get:
 `This application failed to start because it could not find or load the Qt platform plugin "xcb"
in "".
Available platform plugins are: minimal, offscreen, xcb, vnc.`

modify file `pkgs/top-level/python-packages.nix`:
`356 - pyqt5 = pkgs.libsForQt5.callPackage ../development/python-modules/pyqt/5.x.nix {`
`356 + pyqt5 = pkgs.libsForQt57.callPackage ../development/python-modules/pyqt/5.x.nix {`

build tribler again, runs without problem.

## Technical details

* System: NixOS: 17.09pre102667.2839b10 (Hummingbird), trying to build [this revision](https://github.com/xvapx/nixpkgs/commit/31710783f79226a0f34ca17178efa6ae39274346) from a branch i'm working on.
* Nix version: 1.11.7
* Nixpkgs version: 17.09pre102667.2839b10

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24189
