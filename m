From: "frigatefreedom" <frigatefreedom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nixpkgs cannot download xhost-1.0.7.tar.bz2 from any mirror
Date: Sun, 25 Jun 2017 13:22:50 +0000
Message-ID: <26841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26841
X-GitHub-Login: frigatefreedom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Trying to install xhost, but nixos-rebuild (nix-env too) says

> error: cannot download xhost-1.0.7.tar.bz2 from any mirror

but package is available on any mirror.

### Steps to reproduce
1. type `nix-env -iA nixos.xorg.xhost`
2. get the error message

It seems because of wrong sha256.

```
$ sha256sum xhost-1.0.7.tar.bz2
93e619ee15471f576cfb30c663e18f5bc70aca577a63d2c2c03f006a7837c29a  xhost-1.0.7.tar.bz2

```
## Technical details

* System: 17.09pre109180.0d4431cfe9 (Hummingbird)
* Nix version: nix-env (Nix) 1.11.10
* Nixpkgs version: 17.09pre109180.0d4431cfe9
* Sandboxing enabled: `build-use-sandbox = false`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26841
