From: "Thomas Tuegel" <ttuegel@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rocs: Fix meta
Date: Mon, 11 Feb 2019 21:57:22 +0000
Message-ID: <55584.patch.4dc1971211d6@nixpkgs.nixlore.dev>
In-Reply-To: <55584@nixpkgs.nixlore.dev>
References: <55584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55584/commits/4dc1971211d61ae5a16bea26ea56dc36f3a3e55a
X-GitHub-Login: KnairdA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/kde/rocs.nix | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/kde/rocs.nix b/pkgs/applications/kde/rocs.nix
index 0c007b3f09b1..feae7ca81dec 100644
--- a/pkgs/applications/kde/rocs.nix
+++ b/pkgs/applications/kde/rocs.nix
@@ -7,16 +7,19 @@
 
 mkDerivation {
   name = "rocs";
-  nativeBuildInputs = [ extra-cmake-modules makeWrapper kdoctools ];
-  buildInputs = [
-    boost
-    qtbase qtscript qtquickcontrols qtwebkit qtxmlpatterns grantlee
-    kxmlgui kcrash kdeclarative karchive ktexteditor kguiaddons
-  ];
+
   meta = with lib; {
-    homepage = http://www.kde.org;
+    homepage = "https://edu.kde.org/rocs/";
+    description = "A graph theory IDE.";
     license = with licenses; [ gpl2 lgpl21 fdl12 ];
     platforms = lib.platforms.linux;
     maintainers = with maintainers; [ knairda ];
   };
+
+  nativeBuildInputs = [ extra-cmake-modules kdoctools ];
+  buildInputs = [
+    boost
+    qtbase qtscript qtquickcontrols qtwebkit qtxmlpatterns grantlee
+    kxmlgui kcrash kdeclarative karchive ktexteditor kguiaddons
+  ];
 }
