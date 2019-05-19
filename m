From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghcjs tests not running because the compiler version check is nonsensical
Date: Sun, 19 May 2019 14:15:05 +0000
Message-ID: <61710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61710
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We noticed that ghcjs packages always run with `--disable-tests`.

This is most likely accidental, because we have in the generic Haskell builder:

https://github.com/NixOS/nixpkgs/blob/2dca1a6d6e7c41ae8e46b33902ded2af709c3090/pkgs/development/haskell-modules/generic-builder.nix#L132

https://github.com/NixOS/nixpkgs/blob/2dca1a6d6e7c41ae8e46b33902ded2af709c3090/pkgs/development/haskell-modules/generic-builder.nix#L16

For ghcjs, `ghc.version` is `0.2.020170323`.

So the tests don't run because `0.2.020170323 < 7.4`.

The problem here is that ghcjs uses a different versioning scheme from ghc.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61710
