From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Provide GHC builds with dwarf support enabled
Date: Thu, 29 Nov 2018 02:02:50 +0000
Message-ID: <51202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51202
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Debugging Haskell programs is much easier when GHC's DWARF support is enabled.

According to @bgamari, this requires `./configure --enable-dwarf-unwind` when building GHC, and a `libdw` dependency.

---

For the beginning, this should be an optional setting for nixpkgs's GHCs.

But for later, it may make sense to discuss whether this should be the default.

According to @bgamari, there are no drawbacks beyond larger libraries being installed. There are no  run-time overheads when `-g` isn't given for the final linked Haskell program.

This means that download size of Haskell development libraries would increase, but the size of Haskell-built executables would not (neither would closure size as statish-built Haskell exes don't depend on GHC or Haskell libraries). Since developers are most likely very interested in the debugging facilities that DWARF support delivers, this is likely something we want to enable by default.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51202
