From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libbsd: Darwin patch fails to apply after upgrade to 0.8.4 (probably 0.8.5 too?
Date: Tue, 04 Jul 2017 16:59:27 +0000
Message-ID: <27120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27120
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Not sure how difficult it'd be to fix this, but thought I'd note it somewhere.

[Hydra build log](http://hydra.nixos.org/build/54892263)

We recently bumped to 0.8.5 but I don't see any reason that would make the patch apply again (although I can't confirm this myself :)).

If it can't be resolved reasonably perhaps the patch should be dropped and "darwin" removed from `meta.platforms`?

EDIT: Looks like libbsd has a separate "port" for OSX: https://github.com/JackieXie168/libbsd which I've filed an issue on (like was done previously, apparently): https://github.com/JackieXie168/libbsd/issues/2

### Steps to reproduce

Try to build libbsd on Darwin; look at Hydra/Travis build failures.

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
* Nix version: (run `nix-env --version`)
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27120
