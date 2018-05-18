From: "voobscout" <voobscout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] coreutils: fix tests failing on f2fs
Date: Fri, 18 May 2018 12:46:30 +0000
Message-ID: <40719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40719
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

Removed failing test, as originally suggested by @edolstra in the comments:
https://github.com/NixOS/nixpkgs/blob/31712afa7b08a46c8e393a1b63c9fbae576762e6/pkgs/tools/misc/coreutils/default.nix#L26-L35
---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/40719
base-commit: 30c3487e0451defff5b438b425b16e33d46d98e3
