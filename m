From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dante service: change to network-online.target dep
Date: Wed, 31 Jan 2018 01:40:13 +0000
Message-ID: <34435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34435
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fixes dante sometimes failing to start as a result of a race condition around IP assignment (especially during boot-up).

###### Things done

- [x] Built on NixOS
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

`network-online.target` properly depends on the underlying network
management tool (e.g. NixOS static configuration scripts, dhcpcd,
NetworkManager, networkd) signalling that all interfaces are up and
appropriately configured (to whatever degree possible/required), whereas
`network.target` only indicates that the network management tool itself
has started.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/34435
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
