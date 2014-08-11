From: "sheijk" <sheijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: llvm and clang conflict
Date: Mon, 11 Aug 2014 00:29:58 +0000
Message-ID: <3530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3530
X-GitHub-Login: sheijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When installing both LLVM and clang 3.4.2 their address sanitizer libraries will produce a conflict:

> $ nix-env -i llvm clang
> installing `llvm-3.4.2'
> installing`clang-3.4.2'
> building path(s) `/nix/store/l62v8mw36k5nb98bh858jnw2sznz7bir-user-environment'
> collision between`/nix/store/ds8h69qpsrfgcl1b3in2i5ccnx8iy6gh-clang-3.4.2/lib/clang/3.4.2/lib/linux/libclang_rt.asan-x86_64.a' and `/nix/store/2hkdqic3b2wylfbgvbiap8f6p5s6a020-llvm-3.4.2/lib/clang/3.4.2/lib/linux/libclang_rt.asan-x86_64.a'; use`nix-env --set-flag priority NUMBER PKGNAME' to change the priority of one of the conflicting packages
> builder for `/nix/store/gn01rp1d2f4qhphqmyqghwwgi5yln4yq-user-environment.drv' failed with exit code 255
> error: build of`/nix/store/gn01rp1d2f4qhphqmyqghwwgi5yln4yq-user-environment.drv' failed

This is on Debian Jessie/sid. Followed the steps on http://nixos.org/nixpkgs/download.html to install package channel:

> $ nix-channel --add http://nixos.org/channels/nixpkgs-unstable
> $ nix-channel --update

From looking at the list of packages I got a feeling there is a different way to get both llvm and clang but I couldn't figure it out (nixpkgs.llvmPackages.clang, etc.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3530
