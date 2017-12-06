From: "Rodney Lorrimar" <dev@rodney.id.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] saxonb_9_1: init at 9.1.0.8
Date: Wed, 06 Dec 2017 04:08:13 +0000
Message-ID: <32368.patch.e9702365917d@nixpkgs.nixlore.dev>
In-Reply-To: <32368@nixpkgs.nixlore.dev>
References: <32368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32368/commits/e9702365917d834639461b73dad206e2cb5fa396
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

saxonb_8_8 is kept as default saxonb because the newer version is not
a completely compatible replacement.

https://www.saxonica.com/documentation/#!changes/xslt20/8.8-9.1
---
 pkgs/development/libraries/java/saxon/default.nix | 13 ++++++++++++-
 pkgs/top-level/all-packages.nix                   |  5 ++++-
 2 files changed, 16 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/java/saxon/default.nix b/pkgs/development/libraries/java/saxon/default.nix
index 15a89761340e..65eebfc7d611 100644
--- a/pkgs/development/libraries/java/saxon/default.nix
+++ b/pkgs/development/libraries/java/saxon/default.nix
@@ -47,7 +47,7 @@ in {
     license = stdenv.lib.licenses.mpl10;
   };
 
-  saxonb = common {
+  saxonb_8_8 = common {
     pname = "saxonb";
     version = "8.8";
     jar = "saxon8";
@@ -57,4 +57,15 @@ in {
     };
     description = "Complete and conformant processor of XSLT 2.0, XQuery 1.0, and XPath 2.0";
   };
+
+  saxonb_9_1 = common {
+    pname = "saxonb";
+    version = "9.1.0.8";
+    jar = "saxon9";
+    src = fetchurl {
+      url = mirror://sourceforge/saxon/Saxon-B/9.1.0.8/saxonb9-1-0-8j.zip;
+      sha256 = "1d39jdnwr3v3pzswm81zry6yikqlqy9dp2l2wmpqdiw00r5drg4j";
+    };
+    description = "Complete and conformant processor of XSLT 2.0, XQuery 1.0, and XPath 2.0";
+  };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 988e298900eb..aeb66d3fc4df 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11322,9 +11322,12 @@ with pkgs;
 
   mockobjects = callPackage ../development/libraries/java/mockobjects { };
 
+  saxonb = saxonb_8_8;
+
   inherit (callPackages ../development/libraries/java/saxon { })
     saxon
-    saxonb;
+    saxonb_8_8
+    saxonb_9_1;
 
   smack = callPackage ../development/libraries/java/smack { };
 
