From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Improve checking for FHS paths in udev rules
Date: Wed, 03 Feb 2016 14:57:42 +0000
Message-ID: <12804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12804
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently the check against FHS paths in the rule files is only checking against the original paths from in `services.udev.packages`.

However we do fix up some of these paths in the udev rules generator and the warning is against the unfixed rule files and therefore prints a lot of false positives.

This pull request improves the warning and also adds a NixOS option to turn this warning into a failure, so we can use this for VM tests for example and might also be useful for real systems.

Addresses #12722 as well so we can assure that this won't happen again in the future.

Cc: @edolstra

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12804
base-commit: ee68bdc42e2d1f3826d69ca2a2ecca3db108b7b5
