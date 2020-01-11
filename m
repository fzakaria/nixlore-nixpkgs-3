From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-install does not remove its temporary directory
Date: Sat, 11 Jan 2020 01:27:08 +0000
Message-ID: <77481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77481
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Each run of `nixos-install` leaves a temporary directory in $TMPDIR.

**To Reproduce**
Use `nixos-install`, then a new temporary directory is in $TMPDIR.

**Expected behavior**
The temporary directory is removed.

**Additional context**
This code is likely wrong:
https://github.com/NixOS/nixpkgs/blob/89e2c905b78258db29ffa4511b5933d5fe79e285/nixos/modules/installer/tools/nixos-install.sh#L93-L95

The `$tmpdir` reference should be escaped or `tmpdir` defined before the `trap`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/77481
