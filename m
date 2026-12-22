From: "klea" <klea@iwnp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mnemosyne: Add license meta attribute
Date: Tue, 22 Dec 2026 03:54:48 +0000
Message-ID: <605842.patch.b2f829ff908f@nixpkgs.nixlore.dev>
In-Reply-To: <605842@nixpkgs.nixlore.dev>
References: <605842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605842/commits/b2f829ff908f3054dfb754349ef7b1b2fd67433d
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of https://github.com/NixOS/nixpkgs/issues/43716
---
 pkgs/by-name/mn/mnemosyne/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/mn/mnemosyne/package.nix b/pkgs/by-name/mn/mnemosyne/package.nix
index 26d68fc147c2..f0c5a833b29f 100644
--- a/pkgs/by-name/mn/mnemosyne/package.nix
+++ b/pkgs/by-name/mn/mnemosyne/package.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   python3Packages,
   fetchurl,
   anki,
@@ -78,5 +79,13 @@ python3Packages.buildPythonApplication (finalAttrs: {
       results will be used to improve the scheduling algorithms behind the
       software even further.
     '';
+    # <https://sourceforge.net/projects/mnemosyne-proj/> and <https://sourceforge.net/code-snapshots/cvs/m/mn/mnemosyne-proj.zip>'s license say GPLv2
+    # openSM2sync uses LGPLv3, according to v2.10.1's top level LICENSE file, and the included license.
+    license =
+      with lib.licenses;
+      AND [
+        gpl2
+        lgpl3
+      ];
   };
 })
