From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] empathy: clean up slightly
Date: Mon, 28 Oct 2019 01:45:20 +0000
Message-ID: <72133.patch.f3f73844bc79@nixpkgs.nixlore.dev>
In-Reply-To: <72133@nixpkgs.nixlore.dev>
References: <72133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72133/commits/f3f73844bc796b12f6b160826ad047ea1e6ed9c3
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome-3/core/empathy/default.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/desktops/gnome-3/core/empathy/default.nix b/pkgs/desktops/gnome-3/core/empathy/default.nix
index 148c0381ddc3..067772524622 100644
--- a/pkgs/desktops/gnome-3/core/empathy/default.nix
+++ b/pkgs/desktops/gnome-3/core/empathy/default.nix
@@ -12,7 +12,6 @@
 , python3
 , telepathy-glib
 , telepathy-farstream
-, glibcLocales
 , clutter-gtk
 , clutter-gst
 , gst_all_1
@@ -60,11 +59,6 @@ stdenv.mkDerivation rec {
     sha256 = "0sn10fcymc6lyrabk7vx8lpvlaxxkqnmcwj9zdkfa8qf3388k4nc";
   };
 
-  propagatedUserEnvPkgs = [
-    gnome-online-accounts
-    shared-mime-info
-  ];
-
   propagatedBuildInputs = [
     folks
     telepathy-logger
@@ -83,7 +77,6 @@ stdenv.mkDerivation rec {
     libxslt
     yelp-xsl
     python3
-    glibcLocales
   ];
 
   buildInputs = [
@@ -131,7 +124,11 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  LC_ALL = "en_US.UTF-8";
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix XDG_DATA_DIRS : "${shared-mime-info}/share"
+    )
+  '';
 
   passthru = {
     updateScript = gnome3.updateScript {
