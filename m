From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS evaluation speed regression
Date: Wed, 12 Feb 2020 21:13:57 +0000
Message-ID: <79943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79943
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

NixOS evaluation has gotten ~2x slower since 18.09.

**To Reproduce**

    $ command time nix-instantiate nixos/release-combined.nix -A nixos.tests.misc.x86_64-linux --dry-run

on my system (Ryzen 3700X) takes ~1.7s on 18.09, but ~3.2s on master. And for historical perspective, it takes 0.4s on 14.04.

Also, memory usage went from 113 MiB max resident in 14.04, to 395 MiB in 18.09, and 642 MiB on master. (This is with GC_INITIAL_HEAP_SIZE=1m.)

Edit: original numbers for master were inflated by the use of `cleanSource`, which adds about 2 seconds to evaluation time (3182fbdeaae38dd20c1420a23a2c5f99566f280f). But that didn't affect Hydra.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/79943
