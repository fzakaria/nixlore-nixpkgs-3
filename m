From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] test-driver.py: don't leave vde1.ctl around
Date: Sat, 28 Mar 2020 14:37:08 +0000
Message-ID: <83598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83598
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

When running tests interactively, VDE control sockets are left on the filesystem, which can prevent nix-build working. Example + reproducer: https://discourse.nixos.org/t/i-cant-figure-out-how-to-use-a-nix-file-from-a-module/6452

Perhaps we can create the sockets in temporary directory to not make the tree unbuildable while the test is running?

cc @tfc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/83598
base-commit: f8ccef5edb3ffb02dc4d2ed46b3428aef0847f76
