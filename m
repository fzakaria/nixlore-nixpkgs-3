From: "zhangyoufu" <zhangyoufu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] fix vlan interface bring up on boot
Date: Thu, 02 Aug 2018 10:12:05 +0000
Message-ID: <44347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44347
X-GitHub-Login: zhangyoufu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
fix #28620

When the parent interface of a vlan interface is not up (yet), `ip link` cannot bring the vlan interface up. The vlan interface will be automatically brought up when the parent interface is up later.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/44347
base-commit: cd794f42161f1ebe31c8254be006dc5715562606
