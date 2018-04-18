From: "catern" <catern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nix: add a fromGit argument so it can be overridden
Date: Wed, 18 Apr 2018 00:40:57 +0000
Message-ID: <39093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39093
X-GitHub-Login: catern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's no other way to override this attribute: override doesn't work
since it's not an argument of a callPackage call, and
overrideAttrs/overrideDerivation come in too late to change
things. Therefore, since nixUnstable is commented out, this change is
the only way to use fromGit and build from an unreleased git tag.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/39093
base-commit: 332e8b40389e2511cd719e8a7167eb433c530d53
