From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] coretoppings: replace redshift with gammastep
Date: Sat, 03 Oct 2026 02:57:40 +0000
Message-ID: <569651.patch.44dc52411e7c@nixpkgs.nixlore.dev>
In-Reply-To: <569651@nixpkgs.nixlore.dev>
References: <569651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569651/commits/44dc52411e7c133a014423df8fdb5e9b77b12e4e
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The former will soon be removed.
---
 .../misc/cubocore-packages/coretoppings/default.nix       | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/cubocore-packages/coretoppings/default.nix b/pkgs/applications/misc/cubocore-packages/coretoppings/default.nix
index f11cc0a77af6..6b36605034a2 100644
--- a/pkgs/applications/misc/cubocore-packages/coretoppings/default.nix
+++ b/pkgs/applications/misc/cubocore-packages/coretoppings/default.nix
@@ -19,7 +19,7 @@
   bluez,
   networkmanager,
   connman,
-  redshift,
+  gammastep,
   gawk,
   polkit,
   libnotify,
@@ -45,6 +45,10 @@ stdenv.mkDerivation (finalAttrs: {
     ./0001-fix-install-phase.patch
   ];
 
+  postPatch = ''
+    substituteInPlace qwikaccess/scripts/nightmode-{on,off}.sh --replace-fail redshift gammastep
+  '';
+
   nativeBuildInputs = [
     cmake
     ninja
@@ -68,7 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
     bluez
     networkmanager
     connman
-    redshift
+    gammastep
     gawk
     polkit
     libnotify
