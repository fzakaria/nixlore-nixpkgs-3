From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Multiuser mode in darwin freezes
Date: Mon, 02 Oct 2017 00:21:40 +0000
Message-ID: <30008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30008
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Installed `nix` with the new `install.sh` that installs multiuser mode using `nix-daemon`. Now very often when I build anything, my entire computer freezes and needs to be force shutdown.

### Steps to reproduce

Build any derivation not in the store. For example, run `nix-collect-garbage` or make sure that `hello` isn't in the store, and run
```shell
nix-build "<nixpkgs>" -A hello --option build-use-substitutes false
```
## Technical details

* System: OSX 10.13
* Nix version: 1.11.15
* Nixpkgs version: 8.03pre116432.263185aa68
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30008
