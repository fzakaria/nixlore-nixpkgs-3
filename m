From: "Fl-ris" <florismenninga@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tixati: 3.45 -> 3.46
Date: Sun, 20 Dec 2026 14:39:55 +0000
Message-ID: <605080.patch.3fb70bda2084@nixpkgs.nixlore.dev>
In-Reply-To: <605080@nixpkgs.nixlore.dev>
References: <605080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605080/commits/3fb70bda20841d85e508563361822b4cf6832fc3
X-GitHub-Login: Fl-ris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add wrapGAppsHook3 to buildinputs to solve bug
---
 pkgs/by-name/ti/tixati/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ti/tixati/package.nix b/pkgs/by-name/ti/tixati/package.nix
index 2a40822df5f2..1a16947123e5 100644
--- a/pkgs/by-name/ti/tixati/package.nix
+++ b/pkgs/by-name/ti/tixati/package.nix
@@ -11,18 +11,22 @@
   gdk-pixbuf,
   dbus-glib,
   cairo,
+  wrapGAppsHook3,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tixati";
-  version = "3.45";
+  version = "3.46";
 
   src = fetchurl {
     url = "https://download.tixati.com/tixati-${finalAttrs.version}-1.x86_64.manualinstall.tar.gz";
-    hash = "sha256-+qM3J6E9UW679Vfvl3jzrrCdtH1Dh+brA5gNGvmILQM=";
+    hash = "sha256-MeTKpqlED1JaecnVwksyaCcXhpIsjrKKur0CDb3sX/w=";
   };
 
-  nativeBuildInputs = [ autoPatchelfHook ];
+  nativeBuildInputs = [
+    autoPatchelfHook
+    wrapGAppsHook3
+  ];
 
   buildInputs = [
     zlib
