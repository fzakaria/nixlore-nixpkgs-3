From: "StillerHarpo" <StillerHarpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: emacs service doesn't update
Date: Fri, 27 Oct 2017 10:12:36 +0000
Message-ID: <30860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30860
X-GitHub-Login: StillerHarpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
After I added some packages to `emacsWithPackages` and run `nixos-rebuild switch` in standard emacs the packages work but in clientmode theire don't. I already tried to restart the service and reboot my computer.


### Steps to reproduce
- add emacs.nix mine is [this](https://github.com/StillerHarpo/nixosconfiguration/blob/master/emacs.nix)
- add `emacs = {
     enable=true;
     package = import ./emacs.nix;
 };` to nixosconfiguration
- add some packages to emacs.nix
- run `nixos-rebuild switch`



## Technical details

* System: 17.03.1820.a0e6a891ee (Gorilla)
* Nix version: nix-env (Nix) 1.11.14
* Nixpkgs version: "17.03.1820.a0e6a891ee"
* Sandboxing enabled: build-use-sandbox = false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30860
