From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cross compilation regression due to ccCross
Date: Sun, 25 Jan 2015 00:23:51 +0000
Message-ID: <5944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5944
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit 28b6fb61e651a3e2cca57d087781e7ba6ab45e7c broke cross compilation, since it changed lots of packages to refer to `stdenv.ccCross`, which does not exit. Only `gccCross` does.
Grepping for `gccCross` reveals a lot of definitions and uses which may not all be related to the `stdenv` meaning, so I'm not sure what the fix is. Maybe just rename _all_ gccCross to ccCross?

Simple test case:

```
[ambro@nixos:/etc/nixos/nixpkgs/pkgs/stdenv/linux]$ nix-build make-bootstrap-tools-crosspi.nix -A build -o ~/bootstrap-tools
error: attribute ‘ccCross.libc’ missing, at "/etc/nixos/nixpkgs/pkgs/tools/misc/coreutils/default.nix":30:22
(use ‘--show-trace’ to show detailed location information)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5944
