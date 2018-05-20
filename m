From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/tests/mysql-replication: fix test
Date: Sun, 20 May 2018 23:51:03 +0000
Message-ID: <40850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40850
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

#40257. Test failed non-deterministically on [hydra](https://hydra.nixos.org/build/74368515) because data replication sometimes was not finished yet when checking the results. 
Fix this by waiting for replication to finish and make timing more robust.

###### Things done

- [x] Tested via one or more NixOS test(s) for x86_64-linux and i686-linux

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/40850
base-commit: a48088769f1c5f68b11bbd3a21b4b18b3e3d2765
