From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `buildRustCrate` cannot handle dependency to two version of the same named crates
Date: Wed, 02 Oct 2019 19:54:39 +0000
Message-ID: <70270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70270
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
#68296 makes `buildRustCrate` support crate renaming. But the implementation [use only crate name to identify a crate](https://github.com/NixOS/nixpkgs/pull/68296/files#diff-8a4eb609f35e1485456f9c5c8ced5848R21), which leads to problem if there are two crates with same name but different versions.
In this case, we cannot even provide a proper `crateRenames`.

From: https://github.com/NixOS/nixpkgs/pull/68296#issuecomment-537232390

**To Reproduce**
Steps to reproduce the behavior:
1. Crate a rust binary crate with these dependencies. And add `use {a, b};` to `main.rs`
    ```toml
    a = { version = "0.1", package = "libc" }
    b = { version = "0.2", package = "libc" }
    ```
2. We cannot write a correct invocation to `buildRustCrate` with current `crateRenames` to build it. Either `a` or `b` will be not found.

**Expected behavior**
It should be able to build it anyway.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/70270
