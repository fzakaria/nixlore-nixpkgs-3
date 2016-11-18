From: "Jos van den Oever" <jos@vandenoever.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/26] Make kdepim-runtime available to kdepim and akonadi
Date: Fri, 18 Nov 2016 14:37:35 +0000
Message-ID: <20531.patch.a885e11b1a2c@nixpkgs.nixlore.dev>
In-Reply-To: <20531@nixpkgs.nixlore.dev>
References: <20531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20531/commits/a885e11b1a2c5dcaf968e78f6db5c8f922d2bf59
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/kde-5/applications/akonadi.nix        |  3 +++
 pkgs/desktops/kde-5/applications/kdepim-runtime.nix | 10 ++++++++++
 pkgs/desktops/kde-5/applications/kdepim.nix         |  4 ++--
 3 files changed, 15 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/kde-5/applications/akonadi.nix b/pkgs/desktops/kde-5/applications/akonadi.nix
index b7785a15e50d..8542b1254df7 100644
--- a/pkgs/desktops/kde-5/applications/akonadi.nix
+++ b/pkgs/desktops/kde-5/applications/akonadi.nix
@@ -2,6 +2,7 @@
 , ecm
 , kdeApp
 , kdeWrapper
+, kdepim-runtime
 , kdesignerplugin
 , kitemmodels
 , lib
@@ -41,8 +42,10 @@ kdeWrapper unwrapped
     "bin/akonadi_agent_server"
     "bin/akonadi_control"
     "bin/akonadi_rds"
+    "bin/akonadiconsole"
     "bin/akonadictl"
     "bin/akonadiserver"
     "bin/asapcat"
   ];
+  paths = [ kdepim-runtime ];
 }
diff --git a/pkgs/desktops/kde-5/applications/kdepim-runtime.nix b/pkgs/desktops/kde-5/applications/kdepim-runtime.nix
index b8bc06eba21d..4f1e835df08d 100644
--- a/pkgs/desktops/kde-5/applications/kdepim-runtime.nix
+++ b/pkgs/desktops/kde-5/applications/kdepim-runtime.nix
@@ -1,5 +1,8 @@
 { akonadi
+, akonadi-mime
 , akonadi-calendar
+, akonadi-contacts
+, akonadi-notes
 , boost
 , cyrus_sasl
 , ecm
@@ -9,6 +12,7 @@
 , kcontacts
 , kdeApp
 , kdelibs4support
+, kdepim
 , kdoctools
 , kholidays
 , kidentitymanagement
@@ -37,7 +41,10 @@ kdeApp {
   ];
   buildInputs = [
     akonadi.unwrapped
+    akonadi-mime
     akonadi-calendar
+    akonadi-contacts
+    akonadi-notes
     boost
     cyrus_sasl
     kalarmcal
@@ -60,4 +67,7 @@ kdeApp {
     shared_mime_info
     syndication
   ];
+  propagatedBuildInputs = [
+    kdepim.unwrapped
+  ];
 }
diff --git a/pkgs/desktops/kde-5/applications/kdepim.nix b/pkgs/desktops/kde-5/applications/kdepim.nix
index cbbc1f9e1fad..3c39b2fa4084 100644
--- a/pkgs/desktops/kde-5/applications/kdepim.nix
+++ b/pkgs/desktops/kde-5/applications/kdepim.nix
@@ -129,8 +129,7 @@ let
         qtx11extras
         syndication
       ];
-      enableParallelBuilding = true;
-      propagatedUserEnvPkgs = [ akonadi kdepim-runtime ];
+      propagatedUserEnvPkgs = [ akonadi ];
       postInstall = ''
         ln -s ${qtwebengine}/libexec/QtWebEngineProcess $out/bin
         ln -s ${qtwebengine}/resources/icudtl.dat $out/bin
@@ -154,4 +153,5 @@ kdeWrapper unwrapped
     "bin/korganizer"
     "bin/sieveeditor"
   ];
+  paths = [ kdepim-runtime ];
 }
