From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] weston: minor fixups, flip broken check, whoops
Date: Fri, 29 Mar 2019 07:33:24 +0000
Message-ID: <58522.patch.f2063145504c@nixpkgs.nixlore.dev>
In-Reply-To: <58522@nixpkgs.nixlore.dev>
References: <58522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58522/commits/f2063145504c756f2ae05defe42ba51dd4027e66
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/weston/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/window-managers/weston/default.nix b/pkgs/applications/window-managers/weston/default.nix
index 8c9bb5720770..1433448c5cf2 100644
--- a/pkgs/applications/window-managers/weston/default.nix
+++ b/pkgs/applications/window-managers/weston/default.nix
@@ -6,6 +6,7 @@
 # beware of null defaults, as the parameters *are* supplied by callPackage by default
 }:
 
+with stdenv.lib;
 stdenv.mkDerivation rec {
   name = "weston-${version}";
   version = "6.0.0";
@@ -29,7 +30,7 @@ stdenv.mkDerivation rec {
     "-Dbackend-wayland=true"
     "-Dbackend-headless=true"
     "-Dbackend-fbdev=true"
-    "-Dbackend-rdp=${if freerdp == null then "true" else "false"}"
+    "-Dbackend-rdp=${boolToString (freerdp != null)}"
     "-Dscreenshare=true"
     "-Dweston-launch=true"
     "-Dremoting=false" # TODO
@@ -37,13 +38,13 @@ stdenv.mkDerivation rec {
     "-Dtest-junit-xml=false"
     #"--enable-clients"
     #"--disable-setuid-install" # prevent install target to chown root weston-launch, which fails
-  ] ++ stdenv.lib.optional (vaapi != null) "-Dbackend-drm-screencast-vaapi=true"
-    ++ stdenv.lib.optionals (xwayland != null) [
+    "-Dbackend-drm-screencast-vaapi=${boolToString (vaapi != null)}"
+  ] ++ stdenv.lib.optionals (xwayland != null) [
     "-Dxwayland=true"
     "-Dxwayland-path=${xwayland.out}/bin/Xwayland"
   ];
 
-  meta = with stdenv.lib; {
+  meta = {
     description = "Reference implementation of a Wayland compositor";
     homepage = https://wayland.freedesktop.org/;
     license = licenses.mit;
