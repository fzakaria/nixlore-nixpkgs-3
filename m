From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GHC as a test case for complications with cross-compiling
Date: Sat, 14 Jan 2017 01:56:12 +0000
Message-ID: <21874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21874
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since #21268 (or something like it) will hopefully be merged soon, I want to outline the ways in which GHC, as an example, violates the strict staging that PR wants.

First, the GHC build includes support libraries for the target system. In principle, this could be kept with the desired staging with multiple outputs, and including the target libs in the next stage, but it will likely be complicated to do. This issue exists for gcc which has libstdc++, and llvm as it currently exists with compiler-rt etc. build at the same time as the compiler.

Second, and harder to disentangle without upstream support for separating, the GHC build includes *binaries* intended to run on the target platform (in particular, `iserv`, whose whole purpose is to be able to run target code during compile time). Putting these in separate outputs won't be enough: They will also depend on target libs as inputs (e.g. `libiconv` in the `iserv` case).

In principle, both of these could (and probably should) be separated out into different builds from the core compiler itself. But I write this up as a guide to keep in mind until upstreams are as principled as we are :smile: 

cc @Ericson2314

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21874
