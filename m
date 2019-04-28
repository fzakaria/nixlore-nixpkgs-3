From: "Christopher Williamson" <christopher@previ.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] Removed patch file
Date: Sun, 28 Apr 2019 16:50:30 +0000
Message-ID: <60380.patch.73f9fab71dbd@nixpkgs.nixlore.dev>
In-Reply-To: <60380@nixpkgs.nixlore.dev>
References: <60380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60380/commits/73f9fab71dbdfab6b40ba300feea749dd725e63d
X-GitHub-Login: cawilliamson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../rambox/fix-bash-args.patch                | 35 -------------------
 1 file changed, 35 deletions(-)
 delete mode 100644 pkgs/applications/networking/instant-messengers/rambox/fix-bash-args.patch

diff --git a/pkgs/applications/networking/instant-messengers/rambox/fix-bash-args.patch b/pkgs/applications/networking/instant-messengers/rambox/fix-bash-args.patch
deleted file mode 100644
index 2bc9d3eeac5f..000000000000
--- a/pkgs/applications/networking/instant-messengers/rambox/fix-bash-args.patch
+++ /dev/null
@@ -1,35 +0,0 @@
---- a/resources/app.asar.unpacked/node_modules/ad-block/vendor/depot_tools/create-chromium-git-src
-+++ b/resources/app.asar.unpacked/node_modules/ad-block/vendor/depot_tools/create-chromium-git-src
-@@ -1,4 +1,4 @@
--#!/usr/bin/env -S bash -e
-+#!/usr/bin/env bash
- #
- # Copyright (c) 2009 The Chromium Authors. All rights reserved.
- # Use of this source code is governed by a BSD-style license that can be
-@@ -9,6 +9,8 @@
- # Create and configure a local Chromium git repository.
- #
- 
-+set -e
-+
- GITSERVER="${GITSERVER:-git.chromium.org}"
- SVNSERVER="${SVNSERVER:-svn://svn.chromium.org/chrome}"
- TMP=".create_chromium_git_src.$$"
---- a/resources/app.asar.unpacked/node_modules/ad-block/node_modules/bloom-filter-cpp/vendor/depot_tools/create-chromium-git-src
-+++ b/resources/app.asar.unpacked/node_modules/ad-block/node_modules/bloom-filter-cpp/vendor/depot_tools/create-chromium-git-src
-@@ -1,4 +1,4 @@
--#!/usr/bin/env -S bash -e
-+#!/usr/bin/env bash
- #
- # Copyright (c) 2009 The Chromium Authors. All rights reserved.
- # Use of this source code is governed by a BSD-style license that can be
-@@ -9,6 +9,8 @@
- # Create and configure a local Chromium git repository.
- #
- 
-+set -e
-+
- GITSERVER="${GITSERVER:-git.chromium.org}"
- SVNSERVER="${SVNSERVER:-svn://svn.chromium.org/chrome}"
- TMP=".create_chromium_git_src.$$"
- 
