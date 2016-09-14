From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib/default.nix: reorder imports for clarity
Date: Wed, 14 Sep 2016 23:27:01 +0000
Message-ID: <18612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18612
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a step in the direction of making the stdlib more self-documenting.

Group imports according to the kind of functions they contain, in a more
descriptive manner.

I tested whether I made a mistake with the imports by executing `nox-review wip`, and it reported `Nothing changed`.
Sadly, `nix-instantiate --eval --strict --arg system '"x86_64-linux"' --arg config '{ allowBroken = true; allowUnfree = true; }'` does not work, because `mkDerivation` is still way to strict and some asserts block evaluation.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18612
base-commit: 7b65daaab45fd3c6fc8c871e4a1f5ab155547068
