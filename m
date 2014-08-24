From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos: Create firmware output path without links.
Date: Sun, 24 Aug 2014 15:58:14 +0000
Message-ID: <3764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3764
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Especially when `${kernel}/lib/firmware` is referenced, the store path for firmware could get quite large (>= 150 MB on `x86_64-linux`), and for example in VM tests this closure will end up being included in the initrd.

Instead of building up a link farm, we now just dereference/copy over all files into the firmware closure.

Fixes a regression introduced by PR #3505.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3764
base-commit: 669e1a56d6eddc7011a1a29709fbeef243584604
