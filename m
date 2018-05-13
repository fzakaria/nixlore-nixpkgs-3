From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python: introduce `config.pythonPackageOverrides` for proper overrides
Date: Sun, 13 May 2018 01:30:17 +0000
Message-ID: <40417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40417
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The way it was done before didn't even really work because it inherited
top-level `packageOverrides` into `python-packages.nix` and top-level
`packageOverrides` has a different type.

This patch copies the way Haskell and R do the same thing.

- [X] Now it works.
- [X] Nothing changes if you don't use any overrides.
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/40417
base-commit: 714aff4004cbd8396624f798a485f2d724d1233c
