From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/tests/gdk-pixbuf: fix test on i686
Date: Wed, 19 Sep 2018 21:22:03 +0000
Message-ID: <46916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46916
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Test VM [didn't start up on i686](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.gdk-pixbuf.i686-linux) because it tried to create a VM with 4096M RAM but `qemu-system-i386` has a hard 2047M memory limit.

- reduce memory to 2047M on i686.
- increase timeout 300s -> 1800s because the tests are much slower
  on i686 and timed out.

This fixes the test on my machine (but no guarantees for Hydra :smile:).

ZHF #45960 , please backport

###### Things done

- [x] test succeeds on my local machine for i686 and x86_64-linux

---

cc @jtojnar

---
GitHub: https://github.com/NixOS/nixpkgs/pull/46916
base-commit: a0c5dd8a09215e47a67122005a0525febdee8d72
