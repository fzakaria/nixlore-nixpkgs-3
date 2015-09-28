From: "Matthew Maurer" <matthew.r.maurer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetch-cargo-deps: sh -> bash
Date: Mon, 28 Sep 2015 22:22:31 +0000
Message-ID: <10123.patch.a583a5137f16@nixpkgs.nixlore.dev>
In-Reply-To: <10123@nixpkgs.nixlore.dev>
References: <10123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10123/commits/a583a5137f16af1f16bdfbdda9a7022928835edc
X-GitHub-Login: maurer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fetch-cargo-deps actually uses bash features, and should invoke bash
instead.
---
 pkgs/build-support/rust/fetch-cargo-deps | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/rust/fetch-cargo-deps b/pkgs/build-support/rust/fetch-cargo-deps
index ae1ca62050fc..55403563ad3a 100755
--- a/pkgs/build-support/rust/fetch-cargo-deps
+++ b/pkgs/build-support/rust/fetch-cargo-deps
@@ -1,4 +1,4 @@
-#! /bin/sh
+#!/usr/bin/env bash
 
 source $stdenv/setup
 
