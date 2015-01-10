From: "Eelco Dolstra" <eelco.dolstra@logicblox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] kdepimlibs: Get rid of a dependency on boost.dev
Date: Sat, 10 Jan 2015 15:15:07 +0000
Message-ID: <5690.patch.237f9fc866f3@nixpkgs.nixlore.dev>
In-Reply-To: <5690@nixpkgs.nixlore.dev>
References: <5690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5690/commits/237f9fc866f3ae662631eb7dafe7e42cd57aa9f3
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0e8373143eeb77d2806c8ee9be1b47b68675bde9)
---
 pkgs/desktops/kde-4.14/kdelibs/baloo.nix | 4 ++--
 pkgs/desktops/kde-4.14/kdepimlibs.nix    | 7 +++++--
 2 files changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/desktops/kde-4.14/kdelibs/baloo.nix b/pkgs/desktops/kde-4.14/kdelibs/baloo.nix
index 0976639e8033..8883c03274df 100644
--- a/pkgs/desktops/kde-4.14/kdelibs/baloo.nix
+++ b/pkgs/desktops/kde-4.14/kdelibs/baloo.nix
@@ -1,4 +1,4 @@
-{ stdenv, kde, kdelibs, pkgconfig, doxygen, kdepimlibs, xapian, qjson, akonadi, kfilemetadata
+{ stdenv, kde, kdelibs, pkgconfig, doxygen, kdepimlibs, xapian, qjson, akonadi, kfilemetadata, boost
 }:
 
 kde {
@@ -6,7 +6,7 @@ kde {
 # TODO: qmobipocket
 
   buildInputs = [
-    kdelibs kdepimlibs xapian qjson akonadi kfilemetadata
+    kdelibs kdepimlibs xapian qjson akonadi kfilemetadata boost
   ];
 
   nativeBuildInputs = [ pkgconfig doxygen ];
diff --git a/pkgs/desktops/kde-4.14/kdepimlibs.nix b/pkgs/desktops/kde-4.14/kdepimlibs.nix
index 8301e9f4b188..e0f355acdd95 100644
--- a/pkgs/desktops/kde-4.14/kdepimlibs.nix
+++ b/pkgs/desktops/kde-4.14/kdepimlibs.nix
@@ -6,11 +6,14 @@ kde {
   nativeBuildInputs = [ pkgconfig ];
 
   buildInputs =
-    [ gpgme libical libxslt qjson prison
+    [ boost gpgme libical libxslt qjson prison
       openldap cyrus_sasl akonadi shared_desktop_ontologies
     ];
 
-  propagatedBuildInputs = [ kdelibs nepomuk_core boost ];
+  propagatedBuildInputs = [ kdelibs nepomuk_core ];
+
+  # Prevent a dependency on boost.dev. FIXME: move this cmake file to .dev.
+  postInstall = "rm $out/lib/gpgmepp/GpgmeppConfig.cmake";
 
   meta = {
     description = "KDE PIM libraries";
