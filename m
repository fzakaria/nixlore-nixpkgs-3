From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] setup-etc.pl: Fail when symlink/rename fails
Date: Mon, 06 Oct 2014 06:01:53 +0000
Message-ID: <4394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4394
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When `atomicSymlink` can't symlink or rename, it should return failure. This is then handled with `... or die` and `... or warn` which currently never get triggered.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4394
base-commit: f9fddf1e78e48f1810a1ac60431adc17ffc62700
