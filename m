From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskell/hoogle.nix: make an empty packages list possible
Date: Mon, 21 Nov 2016 19:50:17 +0000
Message-ID: <20619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20619
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building hoogle environments with an empty list of packages threw a built-time
error. This was particularly confusing when giving e.g. `(hps: [hps.Cabal])`
which, since `Cabal` is set to `null` (because it’s a distribution package),
would have lead to the same error as an empty list.

It was not useful to throw an error at all, because sometimes one only wants to
build an environment for the distribution packages. We switch to displaying a
warning (because it might be that the user made a mistake).

- [x] tested with an empty list
- [x] tested with a non-empty list

cc @peti @cstrahan

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20619
base-commit: 531bd1f7da3071a127cc2f1ff64dc3fa61c5ebf6
