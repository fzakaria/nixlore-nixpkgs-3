From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [bounty] Package request: zapcc, a very fast C++ compiler (clang++ drop-in)
Date: Thu, 30 Jan 2020 04:05:17 +0000
Message-ID: <78809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78809
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

[`zapcc`](https://github.com/yrnkrn/zapcc#readme) is `clang++` modified to be a persistent, caching server to speed up especially C++ template instantiations, making full **builds faster by small integer factors and iterative incremental builds faster by large integer factors (e.g. 14x for my project)**.

I'm not affiliated with the project but would really like to have it in nixpkgs because it's awesome to work on C++ projects, and it can be great for packaging of large C++ nixpkgs packages like `ceph` which you often have to recompile multiple times until they work (currently a `ceph` build can easily take 1 hour).

**Metadata**

* homepage URL: https://github.com/yrnkrn/zapcc
* source URL: https://github.com/yrnkrn/zapcc
* license: LLVM Release License (same as LLVM as it is a LLVM fork)
* platforms: linux, darwin, windows

## Approach

I _think_ we can just re-use/clone `llvmPackages_7.clang`, perhaps making `llvmPackages_7.zapcc`? (zapcc is currently based on LLVM 7.)

**But the key challenge is** that the `zapcc` repo is a full LLVM megarepo fork that includes both `clang`, `llvm` and so on, while in nixpkgs we bulid them as separate packages.

`zapcc` has a top-level CMake build that builds out of the box on Ubuntu (I tried commit `51132ba40`).

## Bounty

I'll happily pay a 300 EUR bounty to whom can successfully package `zapcc` _to the same level that clang is packaged_ (that is, with the same patches clang has and so on).

Just write here or write me if you want to do it, so that no duplicate work is done :)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/78809
