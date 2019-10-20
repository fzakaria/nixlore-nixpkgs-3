From: "dingxiangfei2009" <dingxiangfei2009@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `pkgsCross.musl64.openssl` stops compiling
Date: Sun, 20 Oct 2019 17:00:39 +0000
Message-ID: <71455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71455
X-GitHub-Login: dingxiangfei2009
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
As of 21st October 2019, `pkgsCross.musl64.openssl` stops building on `release-19.09` branch.

**To Reproduce**
Steps to reproduce the behavior:
Build `pkgsCross.musl64.openssl`.
The build will fail because the necessary assembly code is not emitted.
The missing assembly code appears to do with Intel AES-NI extensions.

**Expected behavior**
Cross compiling openssl to Linux MUSL target should succeed.

**Additional context**
It appears that it is an upstream issue when `openssl` is configured for `linux-generic*` targets.
The immediate remedy would be building `openssl` with `linux-x86` for `x86-linux` systems and `linux-x86_64` for `x86_64-linux` systems. Currently I am studying the difference between the `linux-generic*`, `linux-x86` and `linux-x86_64` variants. If the difference is not that very significant, I guess we can apply this remedy.

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.6, NixOS, 19.09.840.8bf142e001b (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(dingxf): `"home-manager-19.09"`
 - channels(root): `"nixos-19.09.840.8bf142e001b, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71455
