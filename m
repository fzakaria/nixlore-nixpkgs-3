From: "cawilliamson" <cawilliamson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ldc-1.17.0 fails to build
Date: Sun, 05 Jan 2020 09:16:53 +0000
Message-ID: <76973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76973
X-GitHub-Login: cawilliamson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The ldc package (1.17.0) is currently failing to build properly in the unstable branch.

It looks like the following is the culprit:

`std/datetime/timezone.d(2013): Error: file "TZDatabaseDirFile" cannot be found or not in a path specified with '-J'`

**To Reproduce**
Steps to reproduce the behavior:
1. Run `nix-shell -p ldc`
2. Job done!

**Expected behavior**
The package should build and install cleanly.

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.6, NixOS, 20.03pre206632.b0bbacb5213 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(root): `"nixos-20.03pre207998.e0470e11c7a, nixos-small-20.03pre208117.8440abe7e6f"`
 - channels(chrisaw): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

cc @matthewbauer

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76973
