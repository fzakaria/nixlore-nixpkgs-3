From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] [20.03] python2Packages.faulthandler: 3.1 -> 3.2 and fix build
Date: Fri, 27 Mar 2020 17:08:05 +0000
Message-ID: <83508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83508
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This backports the commits in https://github.com/NixOS/nixpkgs/pull/83466, which
"fixes" the broken `faulthandler` build on python2 by disabling the 1 failing
test, and removing bad dependencies on `pytest-faulthandler` (which should no
longer be used as of pytest 5.0).

There are ~40 python packages that depend on it and can now attempt builds!

CC @NixOS/nixos-release-managers

ZHF: #80379

---
GitHub: https://github.com/NixOS/nixpkgs/pull/83508
base-commit: e8d490f4c1a558cdac7aa76e01664a304b28bc0e
