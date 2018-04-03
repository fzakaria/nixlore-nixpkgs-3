From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Backport retpoline support to gcc 4.9
Date: Tue, 03 Apr 2018 13:41:14 +0000
Message-ID: <38394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38394
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, the retpoline mitigation is only available in gcc7 #34383. However, it still exists some old kernels that only compile with `gcc < 5`, such as those in Ubuntu Trusty LTS (kernel 3.13). Moreover, kernel modules loaded on these kernel have also to be compiled with the retpoline mitigation.
Ubuntu (and Debian) integrated retpoline mitigation in their `gcc 4` releases https://bugs.launchpad.net/ubuntu/+source/gcc-4.8/+bug/1749261 .

Latest Ubuntu 3.13 kernel now requires kernel modules compiled with retpoline mitigation. They can no longer be built with Nix gcc toolchain.

What do you think about backporting these patches?
Someone could help on this?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38394
