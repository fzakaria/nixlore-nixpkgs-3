From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/tests/networking: fix routes and virtual tests
Date: Sun, 26 Aug 2018 12:34:55 +0000
Message-ID: <45649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45649
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The "routes" and "virtual" networking tests have failed on hydra for quite some time because the output of  `ip route` has changed. FIxed by modifying the expected outputs coded in the tests.

Hydra failures:

https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.networking.networkd.routes.x86_64-linux
https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.networking.networkd.virtual.x86_64-linux
https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.networking.scripted.routes.x86_64-linux
https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.networking.scripted.virtual.x86_64-linux


###### Things done

- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))

---

cc #40257

---
GitHub: https://github.com/NixOS/nixpkgs/pull/45649
base-commit: 99dc074720664efec074f7db0ae45bbb9a00a461
