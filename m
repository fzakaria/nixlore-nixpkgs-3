From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] services.nsd.zones.<name>.data: Do not interpret '$' sign.
Date: Sun, 16 Aug 2015 19:38:57 +0000
Message-ID: <9284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9284
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch make sure that dollar sign are not interpreted, and kept as-is, which is necessary if people are migrating their zone files from Ubuntu, and followed the following how to:

https://www.digitalocean.com/community/tutorials/how-to-use-nsd-an-authoritative-only-dns-server-on-ubuntu-14-04

No having this will change the file content by interpreting the `$ORIGIN` and `$TTL` shell variables which are empty when running the `zoneFiles` derivation.  This patch replaces this derivation by a copy of the `writeTextDir` of each zone.

cc @aszlig

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9284
base-commit: 9395a4c645530d17e21b76f46384954d2417a668
