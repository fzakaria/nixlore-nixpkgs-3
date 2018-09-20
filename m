From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/tests/networking.virtual: prevent non-deterministic failure
Date: Thu, 20 Sep 2018 09:53:24 +0000
Message-ID: <46949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46949
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The test [failed non-deterministically on Hydra](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.networking.networkd.virtual.x86_64-linux/all) because interfaces sometimes weren't yet fully cleaned up when the result was checked, probably due to high load. Should be fixed by waiting a little.

Please backport to 18.09 #45960. 

###### Things done

- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/46949
base-commit: 280ebc2e40fabc3cf697c812fb0ecfd594446efc
