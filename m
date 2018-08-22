From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Split boost into multiple packages
Date: Wed, 22 Aug 2018 11:19:39 +0000
Message-ID: <45462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45462
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Original Issue description

Currently all Boost libraries are installed into the same output (`out`). This means that a package that uses *any* library gets all of them in its closure, plus assorted crap like `icu4c` (31 MiB). Also, it includes static libraries.

So we should move at least some of them to separate outputs. E.g. Nix only uses `libboost_context` so it would be nice if there was a `boost.context` output.

### Addendum

A number of people in the thread agree that multiple *packages* would be strictly preferable over multiple outputs.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/45462
