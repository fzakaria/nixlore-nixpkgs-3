From: "TravisWhitaker" <TravisWhitaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Pass hoogle-local's buildCommand as a file.
Date: Thu, 22 Aug 2019 02:43:07 +0000
Message-ID: <67228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67228
X-GitHub-Login: TravisWhitaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is necessary when a very large number of packages are included in the
package database. Without this change, setting up the build environment will
fail, since the environment will be too large.

This simply applies the technique mentioned in https://github.com/NixOS/nixpkgs/issues/25057 to solve this problem.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/67228
base-commit: ba5dbceecbf18d33749aa33140ccbcb8a1ef7d6d
