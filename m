From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Allow using LLVM for cross compilation toolchain
Date: Thu, 14 Feb 2019 06:24:54 +0000
Message-ID: <55750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55750
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
The idea is to allow you to build with LLVM by passing something like this in Nixpkgs:

```
nix-build -A hello --arg crossSystem '{ config = "aarch64-unknown-linux-gnu"; useLLVM = true; }'
```

Lots of this is based on the approach taking in wasm-cross repo:

https://github.com/WebGHC/wasm-cross

Unfortunately I haven't gotten libc to cross compile without using GCC.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/55750
base-commit: e636578d384676568c41c30ade94ae01fc62b788
