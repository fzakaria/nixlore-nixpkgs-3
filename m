From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] VM test closure checks
Date: Fri, 11 Oct 2019 14:52:10 +0000
Message-ID: <70981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70981
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds checks to ensure that the `config.system.build.toplevel` derivation of a VM does not have `-dev` outputs or `gcc` in its closure, and that the size of the closure is not unexpectedly high. (The default is 1 GiB, but this can be overriden per test.)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/70981
base-commit: 03423f467f904717a97a2677ce00e5b8927b8932
