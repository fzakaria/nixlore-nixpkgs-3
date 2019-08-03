From: "McDutchie" <McDutchie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: segfault in mksh
Date: Sat, 03 Aug 2019 22:18:22 +0000
Message-ID: <65876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65876
X-GitHub-Login: McDutchie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
mksh segfaults on testing if the `let` builtin supports the `--` end-of-options delimiter 

**To Reproduce**

1. `mksh -c 'let -- x=1'`

Result: segfault

**Expected behavior**
Error message: `mksh: --: -- requires lvalue`

**Additional context**
mksh version: `@(#)MIRBSD KSH R56 2018/01/14` (obtained through `mksh -c 'echo $KSH_VERSION'`)

The exact same mksh version on macOS does not produce this segfault.

Note that this mksh version is outdated; consider [upgrading](http://www.mirbsd.org/mksh.htm).

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.60, NixOS, 19.03.173193.112f522d48c (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.173193.112f522d48c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/65876
