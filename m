From: =?utf-8?q?Viorel-C=C4=83t=C4=83lin_R=C4=83pi=C8=9Beanu?= <rapiteanu.catalin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cjson: fix CVE-2026-16554, CVE-2026-67215, CVE-2026-67216 and CVE-2026-67217
Date: Wed, 16 Dec 2026 21:29:41 +0000
Message-ID: <603416.patch.500fe34969e7@nixpkgs.nixlore.dev>
In-Reply-To: <603416@nixpkgs.nixlore.dev>
References: <603416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603416/commits/500fe34969e78681cd208d300f4b94429f575758
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport the fixes Debian carries in cjson 1.7.19-4:
1. CVE-2026-16554 guards the print_string_ptr counters against overflow on 32-bit platforms
2. CVE-2026-67215 caps JSON Patch graft depth at the parser nesting limit
3. CVE-2026-67216 avoids the exponential recursive comparison in cJSON_Compare
4. CVE-2026-67217 applies JSON Patch arrays atomically

The upstream fixes are still open pull requests, so these Debian backports keep the package
at the current release while including the fixes.

Assisted-by: DeepSeek Harness (DeepSeek-V4.1-Flash)
---
 pkgs/by-name/cj/cjson/package.nix | 32 +++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/pkgs/by-name/cj/cjson/package.nix b/pkgs/by-name/cj/cjson/package.nix
index 3cd80d9f9030..07b692f00533 100644
--- a/pkgs/by-name/cj/cjson/package.nix
+++ b/pkgs/by-name/cj/cjson/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
+  fetchDebianPatch,
   cmake,
   testers,
 }:
@@ -17,6 +18,37 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-WjgzokT9aHJ7dB40BtmhS7ur1slTuXmemgDimZHLVQM=";
   };
 
+  patches = [
+    (fetchDebianPatch {
+      pname = "cjson";
+      version = "1.7.19";
+      debianRevision = "4";
+      patch = "0002-CVE-2026-16554.patch";
+      hash = "sha256-xg6p7T5xnAzWhLq49iqs/9carRpHjl2S2sMMjfvr3g4=";
+    })
+    (fetchDebianPatch {
+      pname = "cjson";
+      version = "1.7.19";
+      debianRevision = "4";
+      patch = "0004-CVE-2026-67215.patch";
+      hash = "sha256-kik2gEw4xbmGZ9yc1PXT/5LeONFLKIfEAeMkM6/FEy4=";
+    })
+    (fetchDebianPatch {
+      pname = "cjson";
+      version = "1.7.19";
+      debianRevision = "4";
+      patch = "0005-CVE-2026-67216.patch";
+      hash = "sha256-RJv/TPogSfLX44yefT+dO/kZTRxnXJCI9836o4PgsGQ=";
+    })
+    (fetchDebianPatch {
+      pname = "cjson";
+      version = "1.7.19";
+      debianRevision = "4";
+      patch = "0006-CVE-2026-67217.patch";
+      hash = "sha256-AAPssemSiyblTwLg3FCEuut+IkqwV1SgKcz2yGTjBG4=";
+    })
+  ];
+
   nativeBuildInputs = [ cmake ];
 
   strictDeps = true;
