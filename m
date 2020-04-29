From: "sorokin" <sorokin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: missing commands: gcov, gcc-ar, gcc-ranlib and others
Date: Wed, 29 Apr 2020 00:03:27 +0000
Message-ID: <86272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86272
X-GitHub-Login: sorokin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
gcc/g++ are not the only commands that are produced by gcc package. There are others. gcov is useful when code coverage need to be computed. gcc-ar/gcc-ranlib are needed when link-time optimization is used.

Apparently newer versions of NixOS don't add these and others gcc commands to system-path/bin.

From what I can see the problem is caused by gcc-wrapper package as it wraps only cpp/gcc/g++ leaving others commands inaccessible.

**To Reproduce**
In shell running gcov prints "gcov: command not found". Same for other commands provided by gcc package.

**Expected behavior**
The expected result of running gcov is: "Usage: gcov [OPTION...] SOURCE|OBJ...". Same for other commands.

**Metadata**
$ shell -p nix-info --run "nix-info -m"
error: attribute 'system' missing, at (string):1:1
 - system: `0`
 - host os: `Linux 4.19.90, NixOS, 19.09.git.dc8a496 (Loris)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-14.12.335.676e8d7"`
 - channels(ivan): `"nixos-14.12.801.221101a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

The NixOS version I run is 19.09 based on commit 83c8fe6e3c6.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86272
