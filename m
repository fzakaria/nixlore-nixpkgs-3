From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update far2l to use newer llvmPackages
Date: Tue, 14 May 2019 20:03:51 +0000
Message-ID: <61511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61511
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Assuming https://github.com/NixOS/nixpkgs/pull/61509 is merged, `far2l` is currently the only package that still uses `llvmPackages_4`, meaning it can be removed once it is no longer needed by this expression. It would be excellent to remove older LLVM builds if we can, since they're expensive to maintain (code wise) and take up plenty of resources on the builders.

Currently it seems `far2l` only uses `llvmPackages_4.stdenv` if the `stdenv` is set to using Clang; in other words, I assume this is a fix for building it on Darwin.

/cc @volth, who maintains `far2l`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61511
