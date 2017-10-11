From: "mightybyte" <mightybyte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: The developPackage function generates a different hash every time
Date: Wed, 11 Oct 2017 22:23:54 +0000
Message-ID: <30331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30331
X-GitHub-Login: mightybyte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Even when nothing changes in the package, when I use the `developPackage` function in my `default.nix` it rebuilds the package every time.

Pinging @shlevy 

### Steps to reproduce

    git clone https://github.com/TaktInc/hadron.git
    git checkout builds-with-nix
    nix-build
    nix-build

## Technical details

* System: Darwin Kernel Version 15.6.0
* Nix version: nix-env (Nix) 1.11.13
* Nixpkgs version: 17.09pre111304.5328102325
* Sandboxing enabled: build-use-sandbox = false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30331
