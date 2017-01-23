From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell: separate "essential" overrides from version overrides
Date: Mon, 23 Jan 2017 11:16:51 +0000
Message-ID: <22052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22052
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Problem

When defining your own package sets as an alternative to `hackage-packages.nix`, it would be nice to re-use `configuration-common.nix` for this package set. However, this is currently difficult due to `configuration-common.nix` also containing overrides of versions of specific packages or changing build flags and so on.

### Solution

I would like to propose that `configuration-common.nix` should only contain overrides of one of the follow kinds:

* Nix-specific configure flags that are needed to find native library dependencies in the nix store
* Disabling test suites that rely on functionality not available in the nix sandbox (network, ...)
* Something else that is essential for *every* package set that I forgot here?

I suggest to move the remaining overrides to `configuration-hackage.nix`. What do you think?

/cc @peti

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22052
