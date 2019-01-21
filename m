From: "voobscout" <voobscout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] coreutils: fix tests failing on f2fs
Date: Mon, 21 Jan 2019 10:11:13 +0000
Message-ID: <54411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54411
X-GitHub-Login: voobscout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

```nixos-rebuild switch``` fails on F2FS based install.

```
============================================================================
Testsuite summary for GNU coreutils 8.29
============================================================================
# TOTAL: 603
# PASS:  464
# SKIP:  138
# XFAIL: 0
# FAIL:  1
# XPASS: 0
# ERROR: 0
============================================================================
See ./tests/test-suite.log
Please report to bug-coreutils@gnu.org
============================================================================
```
The culprit is "du threshold test" in ```tests/du/threshold.sh```

###### Things done

Removed failing test, as originally suggested in the comments:
https://github.com/NixOS/nixpkgs/blob/31712afa7b08a46c8e393a1b63c9fbae576762e6/pkgs/tools/misc/coreutils/default.nix#L26
---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/54411
base-commit: 78aa689b547acb90ac392168c2e878a35f185731
