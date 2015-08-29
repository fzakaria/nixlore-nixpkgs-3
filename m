From: "Benjamin Staffin" <benley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-prefetch-scripts: fix shebang lines for portability
Date: Sat, 29 Aug 2015 02:50:41 +0000
Message-ID: <9509.patch.07ff44c48a3d@nixpkgs.nixlore.dev>
In-Reply-To: <9509@nixpkgs.nixlore.dev>
References: <9509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9509/commits/07ff44c48a3d25640f66a30ef3e1ddc3b69f587c
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In theory this is entirely moot, because these should be used after
the shebang line is rewritten, but this makes them much more likely to
work if they do get run as-is on non-NixOS systems, particularly those
that do not use bash for their /bin/sh (including Ubuntu and Debian).

Moving the -e to a separate line makes it stick even if somebody
invokes them as "bash nix-prefetch-something" for whatever reason.
---
 pkgs/build-support/fetchbzr/nix-prefetch-bzr | 3 ++-
 pkgs/build-support/fetchcvs/nix-prefetch-cvs | 3 ++-
 pkgs/build-support/fetchgit/nix-prefetch-git | 3 ++-
 pkgs/build-support/fetchhg/nix-prefetch-hg   | 3 ++-
 pkgs/build-support/fetchsvn/nix-prefetch-svn | 3 ++-
 pkgs/build-support/fetchzip/nix-prefetch-zip | 3 ++-
 6 files changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/build-support/fetchbzr/nix-prefetch-bzr b/pkgs/build-support/fetchbzr/nix-prefetch-bzr
index 8143fca7025d..5f246c55bb8d 100755
--- a/pkgs/build-support/fetchbzr/nix-prefetch-bzr
+++ b/pkgs/build-support/fetchbzr/nix-prefetch-bzr
@@ -1,4 +1,5 @@
-#! /bin/sh -e
+#!/usr/bin/env bash
+set -e
 
 url=$1
 rev=$2
diff --git a/pkgs/build-support/fetchcvs/nix-prefetch-cvs b/pkgs/build-support/fetchcvs/nix-prefetch-cvs
index f9ed8ffa066f..5818829f8806 100755
--- a/pkgs/build-support/fetchcvs/nix-prefetch-cvs
+++ b/pkgs/build-support/fetchcvs/nix-prefetch-cvs
@@ -1,4 +1,5 @@
-#! /bin/sh -e
+#!/usr/bin/env bash
+set -e
 
 cvsRoot=$1
 module=$2
diff --git a/pkgs/build-support/fetchgit/nix-prefetch-git b/pkgs/build-support/fetchgit/nix-prefetch-git
index ceedf313f28e..6bb5aec8935a 100755
--- a/pkgs/build-support/fetchgit/nix-prefetch-git
+++ b/pkgs/build-support/fetchgit/nix-prefetch-git
@@ -1,4 +1,5 @@
-#! /bin/sh -e
+#!/usr/bin/env bash
+set -e
 
 url=
 rev=
diff --git a/pkgs/build-support/fetchhg/nix-prefetch-hg b/pkgs/build-support/fetchhg/nix-prefetch-hg
index a877b217125f..fac68d28e302 100755
--- a/pkgs/build-support/fetchhg/nix-prefetch-hg
+++ b/pkgs/build-support/fetchhg/nix-prefetch-hg
@@ -1,4 +1,5 @@
-#! /bin/sh -e
+#!/usr/bin/env bash
+set -e
 
 url=$1
 rev=$2
diff --git a/pkgs/build-support/fetchsvn/nix-prefetch-svn b/pkgs/build-support/fetchsvn/nix-prefetch-svn
index 03b9eb9a03df..c42e7443b5fe 100755
--- a/pkgs/build-support/fetchsvn/nix-prefetch-svn
+++ b/pkgs/build-support/fetchsvn/nix-prefetch-svn
@@ -1,4 +1,5 @@
-#! /bin/sh -e
+#!/usr/bin/env bash
+set -e
 
 url=$1
 rev=$2
diff --git a/pkgs/build-support/fetchzip/nix-prefetch-zip b/pkgs/build-support/fetchzip/nix-prefetch-zip
index ccc03e087e52..cef03fd26517 100755
--- a/pkgs/build-support/fetchzip/nix-prefetch-zip
+++ b/pkgs/build-support/fetchzip/nix-prefetch-zip
@@ -1,4 +1,5 @@
-#! /bin/sh -e
+#!/usr/bin/env bash
+set -e
 
 usage(){
     echo  >&2 "syntax: nix-prefetch-zip [OPTIONS] [URL [EXPECTED-HASH]]
