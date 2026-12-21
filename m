From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trackma: run every wrapper in preFixup
Date: Mon, 21 Dec 2026 11:09:10 +0000
Message-ID: <605444.patch.29f1971641cd@nixpkgs.nixlore.dev>
In-Reply-To: <605444@nixpkgs.nixlore.dev>
References: <605444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605444/commits/29f1971641cd1cf0d4b0da01ce1ea80f90502e9e
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/tr/trackma/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/trackma/package.nix b/pkgs/by-name/tr/trackma/package.nix
index c12184b858c3..6f4de5cf6fa4 100644
--- a/pkgs/by-name/tr/trackma/package.nix
+++ b/pkgs/by-name/tr/trackma/package.nix
@@ -86,8 +86,12 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   dontWrapGApps = true;
 
   preFixup =
-    lib.optional withQT "wrapQtApp $out/bin/trackma-qt"
-    ++ lib.optional withGTK "wrapGApp $out/bin/trackma-gtk";
+    lib.optionalString withQT ''
+      wrapQtApp $out/bin/trackma-qt
+    ''
+    + lib.optionalString withGTK ''
+      wrapGApp $out/bin/trackma-gtk
+    '';
 
   desktopItems =
     lib.optional withQT (
