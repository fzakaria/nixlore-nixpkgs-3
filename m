From: "LisannaAtHome" <LisannaAtHome@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Restore ability to build Nix from a git checkout
Date: Fri, 16 Mar 2018 23:58:14 +0000
Message-ID: <37201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37201
X-GitHub-Login: LisannaAtHome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixUnstable used to build Nix from a git checkout, allowing overrideAttrs to be used on it to build Nix from custom git checkouts. Recently nixUnstable has been remapped to just "nixStable" though, which does not get the source from a git checkout. Attempting to use a git checkout on the current nixUnstable fails due to it not using the right builder.

Either nixUnstable should be restored to pulling from a git checkout, or the "common" function in nix/default.nix should be exposed in some way.

https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/package-management/nix/default.nix#L138

---
GitHub: https://github.com/NixOS/nixpkgs/issues/37201
