From: "mkocha2" <mkocha2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 17.03 channel asks user to install unavailable and outdated version of oraclejdk8
Date: Mon, 28 Aug 2017 09:20:31 +0000
Message-ID: <28632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28632
X-GitHub-Login: mkocha2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```Unfortunately, we cannot download file jdk-8u141-linux-x64.tar.gz automatically.
Please go to http://www.oracle.com/technetwork/java/javase/downloads/jdk8-downloads-2133151.html to download it yourself, and add it to the Nix store
using either
  nix-store --add-fixed sha256 jdk-8u141-linux-x64.tar.gz
or
  nix-prefetch-url --type sha256 file:///path/to/jdk-8u141-linux-x64.tar.gz
```
### Steps to reproduce
`nixos-rebuild switch -I nixpkgs=http://nixos.org/channels/nixos-17.03/nixexprs.tar.xz` with configuration.nix containing `oraclejdk8`.

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
* Nix version: 1.11.8
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28632
