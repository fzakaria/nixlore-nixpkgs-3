From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] changes
Date: Thu, 25 Feb 2016 21:27:21 +0000
Message-ID: <13462.patch.abce27921431@nixpkgs.nixlore.dev>
In-Reply-To: <13462@nixpkgs.nixlore.dev>
References: <13462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13462/commits/abce27921431a19d88f1d5527c8cde5622d5ef58
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/kde-5/applications-16.04/akonadi-calendar.nix | 2 +-
 pkgs/desktops/kde-5/applications-16.04/akonadi.nix          | 4 +++-
 pkgs/desktops/kde-5/applications-16.04/kcalcore.nix         | 2 +-
 pkgs/desktops/kde-5/applications-16.04/kcontacts.nix        | 2 +-
 pkgs/desktops/kde-5/applications-16.04/kdepim-runtime.nix   | 2 +-
 pkgs/desktops/kde-5/applications-16.04/kdepim.nix           | 2 +-
 pkgs/desktops/kde-5/applications-16.04/kdepimlibs.nix       | 2 +-
 pkgs/desktops/kde-5/applications-16.04/kgpg.nix             | 2 +-
 pkgs/desktops/kde-5/applications-16.04/kmailtransport.nix   | 2 +-
 pkgs/desktops/kde-5/applications-16.04/kmbox.nix            | 2 +-
 pkgs/desktops/kde-5/applications-16.04/kmime.nix            | 2 +-
 pkgs/desktops/kde-5/applications-16.04/kpimtextedit.nix     | 2 +-
 12 files changed, 14 insertions(+), 12 deletions(-)

diff --git a/pkgs/desktops/kde-5/applications-16.04/akonadi-calendar.nix b/pkgs/desktops/kde-5/applications-16.04/akonadi-calendar.nix
index e12c13f1bc66..ade8a5d1d2f9 100644
--- a/pkgs/desktops/kde-5/applications-16.04/akonadi-calendar.nix
+++ b/pkgs/desktops/kde-5/applications-16.04/akonadi-calendar.nix
@@ -16,7 +16,7 @@ kdeApp {
     makeQtWrapper
   ];
 
-  buildInputs = [
+  propagatedbuildInputs = [
     kio
     kwallet
 
diff --git a/pkgs/desktops/kde-5/applications-16.04/akonadi.nix b/pkgs/desktops/kde-5/applications-16.04/akonadi.nix
index c434873e4659..dcb127e7b74e 100644
--- a/pkgs/desktops/kde-5/applications-16.04/akonadi.nix
+++ b/pkgs/desktops/kde-5/applications-16.04/akonadi.nix
@@ -4,6 +4,7 @@
 , kdoctools
 , makeQtWrapper
 , shared_mime_info
+, kitemviews
 }:
 
 kdeApp {
@@ -15,7 +16,8 @@ kdeApp {
     makeQtWrapper
   ];
 
-  buildInputs = [
+  propagatedbuildInputs = [
+    kitemviews
     shared_mime_info
   ];
 
diff --git a/pkgs/desktops/kde-5/applications-16.04/kcalcore.nix b/pkgs/desktops/kde-5/applications-16.04/kcalcore.nix
index f9d9d23b4cb1..96fbc4b59f64 100644
--- a/pkgs/desktops/kde-5/applications-16.04/kcalcore.nix
+++ b/pkgs/desktops/kde-5/applications-16.04/kcalcore.nix
@@ -14,7 +14,7 @@ kdeApp {
     kdoctools
   ];
 
-  buildInputs = [
+  propagatedbuildInputs = [
     kdelibs4support
     libical
   ];
diff --git a/pkgs/desktops/kde-5/applications-16.04/kcontacts.nix b/pkgs/desktops/kde-5/applications-16.04/kcontacts.nix
index e7dbcf36dfd1..82eb00eca4fd 100644
--- a/pkgs/desktops/kde-5/applications-16.04/kcontacts.nix
+++ b/pkgs/desktops/kde-5/applications-16.04/kcontacts.nix
@@ -17,7 +17,7 @@ kdeApp {
     makeQtWrapper
   ];
 
-  buildInputs = [
+  propagatedbuildInputs = [
     kcodecs
     kcoreaddons
     kconfig
diff --git a/pkgs/desktops/kde-5/applications-16.04/kdepim-runtime.nix b/pkgs/desktops/kde-5/applications-16.04/kdepim-runtime.nix
index 3cb45d2913ce..c1ca7dc10390 100644
--- a/pkgs/desktops/kde-5/applications-16.04/kdepim-runtime.nix
+++ b/pkgs/desktops/kde-5/applications-16.04/kdepim-runtime.nix
@@ -20,7 +20,7 @@ kdeApp {
     kdoctools
   ];
 
-  buildInputs = [
+  propagatedbuildInputs = [
     akonadi
     shared_mime_info
     qtxmlpatterns
diff --git a/pkgs/desktops/kde-5/applications-16.04/kdepim.nix b/pkgs/desktops/kde-5/applications-16.04/kdepim.nix
index d74caf95cbb1..33c4335f50e3 100644
--- a/pkgs/desktops/kde-5/applications-16.04/kdepim.nix
+++ b/pkgs/desktops/kde-5/applications-16.04/kdepim.nix
@@ -29,7 +29,7 @@ kdeApp {
     kdoctools
   ];
 
-  buildInputs = [
+  propagatedbuildInputs = [
     akonadi
     grantlee
     qtwebkit
diff --git a/pkgs/desktops/kde-5/applications-16.04/kdepimlibs.nix b/pkgs/desktops/kde-5/applications-16.04/kdepimlibs.nix
index abf83a5743bb..ea90df23491c 100644
--- a/pkgs/desktops/kde-5/applications-16.04/kdepimlibs.nix
+++ b/pkgs/desktops/kde-5/applications-16.04/kdepimlibs.nix
@@ -34,7 +34,7 @@ kdeApp {
     makeQtWrapper
   ];
 
-  buildInputs = [
+  propagatedbuildInputs = [
     akonadi
     kcontacts
     kitemviews
diff --git a/pkgs/desktops/kde-5/applications-16.04/kgpg.nix b/pkgs/desktops/kde-5/applications-16.04/kgpg.nix
index 3ee925197189..23b371a419c1 100644
--- a/pkgs/desktops/kde-5/applications-16.04/kgpg.nix
+++ b/pkgs/desktops/kde-5/applications-16.04/kgpg.nix
@@ -21,7 +21,7 @@ kdeApp {
     perl
     pkgconfig
   ];
-  buildInputs = [
+  propagatedbuildInputs = [
     boost
     gpgme
     kdelibs
diff --git a/pkgs/desktops/kde-5/applications-16.04/kmailtransport.nix b/pkgs/desktops/kde-5/applications-16.04/kmailtransport.nix
index e34f09cb580c..3e61ba7e6563 100644
--- a/pkgs/desktops/kde-5/applications-16.04/kmailtransport.nix
+++ b/pkgs/desktops/kde-5/applications-16.04/kmailtransport.nix
@@ -18,7 +18,7 @@ kdeApp {
     makeQtWrapper
   ];
 
-  buildInputs = [
+  propagatedbuildInputs = [
     kcmutils
     kmime
     kwallet
diff --git a/pkgs/desktops/kde-5/applications-16.04/kmbox.nix b/pkgs/desktops/kde-5/applications-16.04/kmbox.nix
index ae2b5afb2c35..b8326634626e 100644
--- a/pkgs/desktops/kde-5/applications-16.04/kmbox.nix
+++ b/pkgs/desktops/kde-5/applications-16.04/kmbox.nix
@@ -13,7 +13,7 @@ kdeApp {
     kdoctools
   ];
 
-  buildInputs = [
+  propagatedbuildInputs = [
     kmime
   ];
 
diff --git a/pkgs/desktops/kde-5/applications-16.04/kmime.nix b/pkgs/desktops/kde-5/applications-16.04/kmime.nix
index 16ae5f663952..53de177dfef2 100644
--- a/pkgs/desktops/kde-5/applications-16.04/kmime.nix
+++ b/pkgs/desktops/kde-5/applications-16.04/kmime.nix
@@ -13,7 +13,7 @@ kdeApp {
     kdoctools
   ];
 
-  buildInputs = [
+  propagatedbuildInputs = [
     kcodecs
   ];
 
diff --git a/pkgs/desktops/kde-5/applications-16.04/kpimtextedit.nix b/pkgs/desktops/kde-5/applications-16.04/kpimtextedit.nix
index bde9755d52a4..74ba0d66d7cb 100644
--- a/pkgs/desktops/kde-5/applications-16.04/kpimtextedit.nix
+++ b/pkgs/desktops/kde-5/applications-16.04/kpimtextedit.nix
@@ -20,7 +20,7 @@ kdeApp {
     kdoctools
   ];
 
-  buildInputs = [
+  propagatedbuildInputs = [
     grantlee
     kcoreaddons
     kemoticons
