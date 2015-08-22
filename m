From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] all-packages: Apply packageOverrides package-by-package
Date: Sat, 22 Aug 2015 21:27:23 +0000
Message-ID: <9400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9400
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit rewrites the package recursion so that, rather than a package expression seeing all of the un-overriden packages, it sees all of the overriden packages except for the package that is currently being evaluated.

It also implements recursive merging, but this isn't useful yet because the meta-package has to use 'with pkgs.x' instead of rec.

Also note that this is not a mass-rebuild (hashes are identical).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9400
base-commit: d31f58c6889574bd2ab4b7ea3c8670d6e66f0d99
