From: "fkz" <fkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: postfix module: service doesn't start because of postalias: fatal: open database /var/lib/postfix/conf/aliases.db: Permission denied
Date: Sat, 22 Apr 2017 14:10:00 +0000
Message-ID: <25113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25113
X-GitHub-Login: fkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
the postfix service doesn't start because pre-start fails with

   postalias: fatal: open database /var/lib/postfix/conf/aliases.db: Permission denied

### Steps to reproduce
just enable the postfix module:
in configuration.nix: `{ services.postfix.enable = true; }`

The postfix server then doesn't start because in https://github.com/NixOS/nixpkgs/blob/release-17.03/nixos/modules/services/mail/postfix.nix#L517:
`postalias /var/lib/postfix/conf/aliases`
fails with error message:

   postalias: fatal: open database /var/lib/postfix/conf/aliases.db: Permission denied

The reason is that `/var/lib/postfix/conf/aliases` is a symlink to the nix store; and `postalias` tries to create `aliases.db` with the same permissions as `aliases` which is owned by the nix store.
But `/var/lib/postfix/conf` is not owned by the nix store.

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
17.09pre-git (Hummingbird)
* Nix version: (run `nix-env --version`)
nix-env (Nix) 1.11.6
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
nixpkgs=https://github.com/NixOS/nixpkgs-channels/archive/f0fac3b578086066b47360de17618448d066b30e.tar.gz

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25113
