From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/tests/netdata: fix non-deterministic failure
Date: Sun, 26 Aug 2018 11:43:39 +0000
Message-ID: <45647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45647
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The test sporadically failed on hydra for [x86_64-linux](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.netdata.x86_64-linux)  and [i686](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.netdata.i686-linux) when a request was made
before the service was actually listening on its port.

Explicitly wait for the port to open.

###### Things done

- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/45647
base-commit: 99dc074720664efec074f7db0ae45bbb9a00a461
