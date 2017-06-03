From: "armijnhemel" <armijnhemel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qt5: .qhelpgenerator-wrapped file not found
Date: Sat, 03 Jun 2017 10:49:16 +0000
Message-ID: <26347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26347
X-GitHub-Login: armijnhemel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I downloaded Qt5 from the nix-channel and it seems some files are missing.

/nix/store/w6q940m6s7hynyjnl6vw0w8r1fwxrnwl-qt-5.8.0/bin/qhelpgenerator is a symbolic link to /nix/store/7sjhg5d7yd9wqjh6grzxszbsb2yc526m-qttools-5.8.0-dev/bin/qhelpgenerator which is a shell script that has the linke:

    exec -a "$0" "/nix/store/vn9dzrwvw0b4by6ahgcs9j7j514afw1p-qttools-5.8.0/bin/.qhelpgenerator-wrapped"  "${extraFlagsArray[@]}" "$@"

but the .qhelpgenerator-wrapped file does not exist.

This is with the latest nixpkgs (commit b520c30d9ece95b8c64caf6691db99d486e08717 )

### Steps to reproduce



## Technical details


$  lsb_release -a
LSB Version:	:core-4.1-amd64:core-4.1-noarch:cxx-4.1-amd64:cxx-4.1-noarch:desktop-4.1-amd64:desktop-4.1-noarch:languages-4.1-amd64:languages-4.1-noarch:printing-4.1-amd64:printing-4.1-noarch
Distributor ID:	Fedora
Description:	Fedora release 25 (Twenty Five)
Release:	25
Codename:	TwentyFive

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26347
