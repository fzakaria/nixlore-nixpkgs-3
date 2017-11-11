From: "nyarly" <nyarly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rust stdlib ctags
Date: Sat, 11 Nov 2017 20:30:48 +0000
Message-ID: <31536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31536
X-GitHub-Login: nyarly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When writing Rust code, it would be really handy to have ctags for the stdlib. However, rusty-tags, which generates these tags, expects to write its tagfile into the same directory as the source. Since rust-src gets installed in /nix/store this causes an error.

What would be nice would be a pre-built tags file for the rustSource, and a command to emit the path to said file e.g. `rust-tags-path vi`

### Steps to reproduce

nix-env -iA nixpkgs.rustPlatform.rustSource
export RUST_SRC_PATH=(...)
rusty-ctags vi
```
Fetching source and metadata ...
Creating tags for the standard library ...
Read-only file system (os error 30)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31536
