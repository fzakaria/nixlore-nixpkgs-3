From: "hakuch" <hakuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] clingo, gringo: Revert opam solver dependency changes
Date: Sat, 12 Nov 2016 13:47:05 +0000
Message-ID: <20365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20365
X-GitHub-Login: hakuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This change fixes https://github.com/NixOS/nixpkgs/issues/20364.

- Reverts the change to the monolithic `clingo` package in favor of the
  previous split between `clasp` and `gringo` since `opam` works with
  the latter but not (for some reason) with the former.

- Adds explicit non-support for Python in `gringo`. This is not necessary
  for opam.

- Forces usage of the `std::to_string` functions in the C++ standard
  library instead of the incomplete alternative implementations inside
  of the `gringo` sources.

The latter two changes resolve the original compilation errors of `gringo` that prompted the change in the first place.

@sternenseemann @Zimmi48 @vbgl

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20365
base-commit: aa0238ece0b54d870902fa7fb72b9de3d1cf4607
