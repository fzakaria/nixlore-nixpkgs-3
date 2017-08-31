From: "romildo" <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/15] mate: organize packages in base and extra
Date: Thu, 31 Aug 2017 03:32:40 +0000
Message-ID: <28781.patch.dd230e33d61a@nixpkgs.nixlore.dev>
In-Reply-To: <28781@nixpkgs.nixlore.dev>
References: <28781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28781/commits/dd230e33d61aff1faa6b69044a8090e8b1baba34
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/mate/default.nix | 23 ++++++++++++++++++++++-
 1 file changed, 22 insertions(+), 1 deletion(-)

diff --git a/pkgs/desktops/mate/default.nix b/pkgs/desktops/mate/default.nix
index fd326b6bbbbb..2a47e6d97567 100644
--- a/pkgs/desktops/mate/default.nix
+++ b/pkgs/desktops/mate/default.nix
@@ -1,5 +1,7 @@
 { callPackage, pkgs }:
+
 rec {
+
   atril = callPackage ./atril { };
   caja = callPackage ./caja { };
   caja-extensions = callPackage ./caja-extensions { };
@@ -8,11 +10,30 @@ rec {
   };
   engrampa = callPackage ./engrampa { };
   eom = callPackage ./eom { };
-  pluma = callPackage ./pluma { };
   mate-common = callPackage ./mate-common { };
   mate-desktop = callPackage ./mate-desktop { };
   mate-icon-theme = callPackage ./mate-icon-theme { };
   mate-icon-theme-faenza = callPackage ./mate-icon-theme-faenza { };
   mate-terminal = callPackage ./mate-terminal { };
   mate-themes = callPackage ./mate-themes { };
+  pluma = callPackage ./pluma { };
+
+  basePackages = [
+    caja
+    mate-common
+    mate-desktop
+    mate-icon-theme
+    mate-themes
+  ];
+
+  extraPackages = [
+    atril
+    cajaWithExtensions
+    engrampa
+    eom
+    mate-icon-theme-faenza
+    mate-terminal
+    pluma
+  ];
+  
 }
