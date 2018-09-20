From: "et4te" <et4te@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildRustPackage does not produce static libraries
Date: Thu, 20 Sep 2018 14:00:15 +0000
Message-ID: <46985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46985
X-GitHub-Login: et4te
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Whilst using the latest buildRustPackage from master or from the mozilla overlay, if you use the following flags in Cargo.toml:

```toml
[lib]
crate-type = ["staticlib", "cdylib"]
```

A dynamic library gets created in $out/bin when it should be in /lib and more importantly no static lib (a .so is produced but no .a). Running `cargo build --release` manually builds both as expected.

### Steps to reproduce

Add crate-type "staticlib" to Cargo.toml.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46985
