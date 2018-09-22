From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/tests/prosody: use sqlite database
Date: Sat, 22 Sep 2018 20:24:46 +0000
Message-ID: <47185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47185
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The test didn't catch an issue with `luadbi` (see #47156) because it used internal storage only. Enable sql (which uses sqlite3 by default) to also test sql access.

Please backport to 18.09 (QA).

###### Things done

- [x] test succeeds in a sandbox (after #47156 is merged)

---

cc @Mic92

---
GitHub: https://github.com/NixOS/nixpkgs/pull/47185
base-commit: 9fee74d61694184b41ad1a3aed6cf7a791ed77e8
