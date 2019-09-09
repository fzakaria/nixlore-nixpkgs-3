From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ghc: compile with DWARF support by default
Date: Mon, 09 Sep 2019 16:00:59 +0000
Message-ID: <68362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68362
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows our GHCs to build programs with DWARF debug information
when -g is passed, see https://ghc.haskell.org/trac/ghc/wiki/DWARF.

Compiling with debug symbols is off by default until GHC ticket [#15960](https://ghc.haskell.org/trac/ghc/ticket/15960)
(Using -g causes differences in generated core) is fixed.

This differs with https://github.com/NixOS/nixpkgs/pull/52255 which makes the whole support optional and instead exposes another package set, which was brought up as problematic.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/68362
base-commit: d79c1821cf135018f7dedf5ccfd27ed3d3616e16
