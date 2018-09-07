From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cryptsetup: enable and fix tests
Date: Fri, 07 Sep 2018 22:51:53 +0000
Message-ID: <46346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46346
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Some tests use O_DIRECT which is filesystem dependent and fails in a sandbox as well as on some filesystems (btrfs, zfs) without sandboxing. The tests pass when run on an ext4 fs. Tests making implicit assumptions on the underlying fs aren't really useful. (I'll open an upstream issue about that).

Patch out O_DIRECT and disable the 4 test cases that still fail in a sandbox. See discussion in #46151.

Closes #46151.

###### Things done

- [x] builds and passes tests with sandboxing enabled on NixOS

--

cc @Mic92 @oxij

---
GitHub: https://github.com/NixOS/nixpkgs/pull/46346
base-commit: a02002debacc30a151494c0c7b069e0ef2800a60
