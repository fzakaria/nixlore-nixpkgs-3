From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: akonadiselftest does not show icons
Date: Wed, 26 Apr 2017 08:23:51 +0000
Message-ID: <25238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25238
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

akonadiselftest, a diagnostic part of akonadi, does not show the icons with the tests. This makes it hard to read the status.

akonadi, installed in an empty user account should be fully functional, even when there is no other part of KDE, such as Plasma, installed.

### Steps to reproduce

* setup NixOS system without KDE
* log into X with xterm
* install akonadi
* start akonadiselftest
* observe that no icons are shown for error, warning or ok.

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
17.03.902.536d3..
* Nix version: (run `nix-env --version`)
1.11.8
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
17.03.902.536d3..

wrong:
![screenshot_20170425_094605](https://cloud.githubusercontent.com/assets/608417/25424969/88c682e2-2a6a-11e7-9cc8-368fb93f069f.png)

correct:
![correct](https://cloud.githubusercontent.com/assets/608417/25425083/052c87d2-2a6b-11e7-9c3a-52d94131bcae.png)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25238
