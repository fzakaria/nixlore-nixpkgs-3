From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: llvm_39 llvm-config changes
Date: Wed, 19 Oct 2016 03:31:29 +0000
Message-ID: <19672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19672
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The addition of the `lib` output also changes the user interface (!) of `llvm-config`.
### Steps to reproduce

`llvm-config` must now be invoked with nix-specific flags, `--link-static` or `--link-shared`.
## Problem

This means that any downstream uses of `llvm-config` will need nix-specific patches, which is not going to fly in my world at least.
## Question

Would having an `llvm_39-full` variant in `nixpkgs` that doesn't require special support be okay?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19672
