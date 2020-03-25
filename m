From: "Savanni D'Gerinel" <savanni@luminescent-dreams.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] Changes from code review
Date: Wed, 25 Mar 2020 02:07:15 +0000
Message-ID: <83336.patch.f57c85d0db7c@nixpkgs.nixlore.dev>
In-Reply-To: <83336@nixpkgs.nixlore.dev>
References: <83336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83336/commits/f57c85d0db7c60ad61444a1abb434f51561bb652
X-GitHub-Login: savannidgerinel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 +++
 .../applications/misc/fitnesstrax/default.nix | 47 +++++++++++--------
 2 files changed, 33 insertions(+), 20 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b59199bc767c..8ef8eb4ad4dd 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -8327,6 +8327,12 @@
     githubId = 474343;
     name = "Xavier Zwirtz";
   };
+  savannidgerinel = {
+    email = "savanni@luminescent-dreams.com";
+    github = "savannidgerinel";
+    githubId = 8534888;
+    name = "Savanni D'Gerinel";
+  }
 }
 
 
diff --git a/pkgs/applications/misc/fitnesstrax/default.nix b/pkgs/applications/misc/fitnesstrax/default.nix
index a17b69a337d1..ab39914e128f 100644
--- a/pkgs/applications/misc/fitnesstrax/default.nix
+++ b/pkgs/applications/misc/fitnesstrax/default.nix
@@ -1,31 +1,38 @@
-{ pkgs,
-  fetchFromGitHub ? pkgs.fetchFromGitHub,
-  stdenv ? pkgs.stdenv,
-  rustPlatform ? pkgs.rustPlatform,
-  wrapGAppsHook ? pkgs.wrapGAppsHook,
+{ pkgs
+, fetchFromGitHub
+, stdenv
+, rustPlatform
+, atk
+, gnome2
+, cairo
+, glib
+, gdk_pixbuf
+, gtkd
+, gtk3
+, wrapGAppsHook
 }:
 rustPlatform.buildRustPackage rec {
-  name = "fitnesstrax-${version}";
+  name = "fitnesstrax";
   version = "0.1.0";
 
   src = fetchFromGitHub {
     owner = "luminescent-dreams";
     repo = "fitnesstrax";
-    rev = "516a9e48978ac0f90bbbeade34d626211ccb78a3";
+    rev = "0.1.0";
     sha256 = "1k6zhnbs0ggx7q0ig2abcnzprsgrychlpvsh6d36dw6mr8zpfkp7";
   };
 
-  nativeBuildInputs = [
-    pkgs.glib
-    pkgs.atk
-    pkgs.gnome2.pango
-    pkgs.cairo
-    pkgs.glib
-    pkgs.gdk_pixbuf
-    pkgs.gtkd
-    pkgs.gtk3
-    wrapGAppsHook
-    ];
+  buildInputs = [
+    atk
+    gnome2.pango
+    cairo
+    glib
+    gdk_pixbuf
+    gtkd
+    gtk3
+  ];
+
+  nativeBuildInputs = [ wrapGAppsHook ];
 
   cargoSha256 = "0p0d72njx5m2v6x94sxc2ldjipl4j3cw876shbdq7ghkjjkxv93m";
 
@@ -33,10 +40,10 @@ rustPlatform.buildRustPackage rec {
     mkdir -p $out/share/glib-2.0/schemas
     cp -r $src/share/* $out/share/
     glib-compile-schemas $out/share/glib-2.0/schemas
-    '';
+  '';
 
   meta = with stdenv.lib; {
-    description = "Privacy-first fitness tracking. Your health, your data, your machine.";
+    description = "Privacy-first fitness tracking";
     homepage = "https://github.com/luminescent-dreams/fitnesstrax";
     license = licenses.bsd3;
     maintainers = [ "savanni@luminescent-dreams.com" ];
