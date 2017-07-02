From: "swflint" <swflint@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-prefetch-git doesn't provide correct hash if submodules are in use
Date: Sun, 02 Jul 2017 04:51:27 +0000
Message-ID: <27033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27033
X-GitHub-Login: swflint
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
If a repository has submodules, nix-prefetch-git will not provide the correct sha256 hash, as it will not correctly fetch submodules.


### Steps to reproduce
see https://gist.github.com/swflint/d639c745c36e1b345d42adec5fabee92

solution can apparently be found on 
https://github.com/NixOS/nixpkgs/blob/756e69bf97c5170408b9511d57c04f4c772c458d/pkgs/build-support/fetchgit/nix-prefetch-git#L11 (thanks tilpner)

## Technical details

* System: 17.09pre109180.0d4431cfe9 (Hummingbird)
* Nix version: nix-env (Nix) 1.11.10
* Nixpkgs version: 17.09pre109180.0d4431cfe9
* Sandboxing enabled: no

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27033
