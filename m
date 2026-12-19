From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] antiword: 0.37-unstable-2026-06-03 -> 0.38.2 (#603678)
Date: Sat, 19 Dec 2026 21:56:23 +0000
Message-ID: <604817.patch.9c773f960b16@nixpkgs.nixlore.dev>
In-Reply-To: <604817@nixpkgs.nixlore.dev>
References: <604817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604817/commits/9c773f960b166f10c1da2632f6d051d652787171
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 ...ffer_overflow_wordole_c_CVE-2014-8123.patch | 18 ------------------
 pkgs/by-name/an/antiword/package.nix           |  8 +++-----
 2 files changed, 3 insertions(+), 23 deletions(-)
 delete mode 100644 pkgs/by-name/an/antiword/10_fix_buffer_overflow_wordole_c_CVE-2014-8123.patch

diff --git a/pkgs/by-name/an/antiword/10_fix_buffer_overflow_wordole_c_CVE-2014-8123.patch b/pkgs/by-name/an/antiword/10_fix_buffer_overflow_wordole_c_CVE-2014-8123.patch
deleted file mode 100644
index ebf2f0900d98..000000000000
--- a/pkgs/by-name/an/antiword/10_fix_buffer_overflow_wordole_c_CVE-2014-8123.patch
+++ /dev/null
@@ -1,18 +0,0 @@
-Description: Add check for buffer overflow with malformed input files
-Author: <eriks@debian.org>
-Bug-Debian: http://bugs.debian.org/407015
-Last-Update: 2009-06-03
-
---- antiword-0.37~/wordole.c	2005-08-26 21:49:57.000000000 +0200
-+++ antiword-0.37/wordole.c	2009-06-03 22:31:15.948014682 +0200
-@@ -259,6 +259,10 @@
- 		}
- 		tNameSize = (size_t)usGetWord(0x40, aucBytes);
- 		tNameSize = (tNameSize + 1) / 2;
-+		if ( tNameSize > sizeof(atPPSlist[iIndex].szName)) {
-+			werr(0, "Name Size of PPS %d is too large", iIndex);
-+			tNameSize = sizeof(atPPSlist[iIndex].szName);
-+		}
- 		vName2String(atPPSlist[iIndex].szName, aucBytes, tNameSize);
- 		atPPSlist[iIndex].ucType = ucGetByte(0x42, aucBytes);
- 		if (atPPSlist[iIndex].ucType == 5) {
diff --git a/pkgs/by-name/an/antiword/package.nix b/pkgs/by-name/an/antiword/package.nix
index 4db4e39eeea1..d323e06acc95 100644
--- a/pkgs/by-name/an/antiword/package.nix
+++ b/pkgs/by-name/an/antiword/package.nix
@@ -6,17 +6,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "antiword";
-  version = "0.37-unstable-2026-06-03";
+  version = "0.38.2";
 
   src = fetchFromGitHub {
     owner = "grobian";
     repo = "antiword";
-    rev = "82515aad16ceedc1061ae3777acb99c90d3d3e08";
-    hash = "sha256-f3XklzP8ANgPI6JrHWUJpgKD4ZyQ5C8vQ/q0oHc63h4=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-RR8CVn+sgA4iHNVb3E4WGXfa1Z+zsfbPdYRUnrGQ9Hs=";
   };
 
-  patches = [ ./10_fix_buffer_overflow_wordole_c_CVE-2014-8123.patch ];
-
   makeFlags = [
     "PREFIX=$(out)"
     "CC=${stdenv.cc.targetPrefix}cc"
