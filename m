From: "kampfschlaefer" <kampfschlaefer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] [WIP, RFC] networking: add veth pairs via nix config
Date: Sun, 21 Feb 2016 17:42:15 +0000
Message-ID: <13181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13181
X-GitHub-Login: kampfschlaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows to define veth pairs and use them in other network components or
with containers and network namespaces.

One issue I didn't yet manage to solve: When releasing veths from network
namespaces, the devices are gone. But the systemd-unit doesn't recognize this.
It only detects the -netdev job as failed when the stop fails (which fails as
the device is already gone).

Because of this it is not possible to use these veth pairs with containers
without manual intervention. Or maybe it works with a clever definition of
unit-dependencies?

Also the networkd-way of doing this is missing completely…

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13181
base-commit: c18fd96a8c2b6dd5b95bfe37e83c08cacf6230dc
