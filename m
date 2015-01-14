From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellngPackages: Should `env` provide `cabal-install`?
Date: Wed, 14 Jan 2015 10:30:28 +0000
Message-ID: <5764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5764
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new `haskellngPackages` gives us the very nice `env` attribute, and when combined with `cabal2nix --shell` it's trivial to enter a build environment for projects. However, the build environment doesn't contain `cabal` itself, which means that we have to manually edit the `shell.nix` to bring that tool in.

@peti, what do you think about having `env` always depend on `cabal-install`?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5764
