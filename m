From: "bugaev" <bugaev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: keynav package: grid is visible only for every other key click
Date: Fri, 06 Oct 2017 14:40:34 +0000
Message-ID: <30160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30160
X-GitHub-Login: bugaev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
keynav is using a 2x2 grid overlaid on the screen to refine the area where the mouse pointer should move. With every click on the keyboard, the target area is reduced by half by choosing either top, bottom, right or left parts of the grid. The grid is visible at first, but then it disappears with every other refinement of the target area and reappears with the following refinement. Keys moving the grid around without resizing it work as expected, the grid is visible all the time.


### Steps to reproduce
1) In KDE5, open Konsole
2) In command line, type: keynav
3) Invoke keynav navigation: hit "Ctrl-;". The grid appears.
4) Refine the target area: click "j" or "k" or "l" or "h"; observe the grid disappearing.
5) Click one of the keys in (4), observe reappearance of the grid. The size of the grid suggests that in (4), the resizing has happened. It was only the visibility of the grid that has changed.
6) Repeat steps (4) and (5), observe grid disappearing and appearing on the screen.


## Technical details

* System: NixOS, 17.09pre113138.96457d26dd (Hummingbird)
* Nix version: nix-env (Nix) 1.11.13
* Nixpkgs version: 17.09pre113138.96457d26dd 
* Sandboxing enabled: build-use-sandbox = false

Additional info: keynav works perfectly fine on a 16.09 system with KDE4.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30160
