From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lib.mkEnableOption: assert the non-usage of common easily matchable misuses
Date: Fri, 13 Nov 2026 18:49:09 +0000
Message-ID: <587800.patch.84d2df97973c@nixpkgs.nixlore.dev>
In-Reply-To: <587800@nixpkgs.nixlore.dev>
References: <587800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587800/commits/84d2df97973c50da94fc319b1f2befd2af8ad75b
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/options.nix | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/lib/options.nix b/lib/options.nix
index 158cbac09613..2b7535c433c2 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -186,12 +186,19 @@ rec {
   */
   mkEnableOption =
     name:
-    mkOption {
-      default = false;
-      example = true;
-      description = "Whether to enable ${name}.";
-      type = lib.types.bool;
-    };
+    lib.pipe
+      (mkOption {
+        default = false;
+        example = true;
+        description = "Whether to enable ${name}.";
+        type = lib.types.bool;
+      })
+      [
+        (lib.throwIf (lib.hasSuffix "." name) "lib.mkEnableOption already adds a \".\" to the end of the description.")
+        (lib.throwIf (lib.hasSuffix ".\n" name) "lib.mkEnableOption already adds a \".\" to the end of the description.")
+        (lib.throwIf (lib.hasPrefix "Whether" name) "lib.mkEnableOption already adds a \"Whether to enable \" to the beginning of the description.")
+        (lib.throwIf (lib.hasPrefix "Enable" name) "lib.mkEnableOption already adds a \"Whether to enable \" to the beginning of the description.")
+      ];
 
   /**
     Creates an Option attribute set for an option that specifies the
