From: "Teal Gaure" <~@Teal.Gr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] googleearth: 7.1.4.1529 -> 7.1.8.3036-r0
Date: Thu, 22 Mar 2018 20:47:15 +0000
Message-ID: <37655.patch.7e97364bd64b@nixpkgs.nixlore.dev>
In-Reply-To: <37655@nixpkgs.nixlore.dev>
References: <37655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37655/commits/7e97364bd64bf98481e831d28a8920672da490d8
X-GitHub-Login: TealG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/googleearth/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/misc/googleearth/default.nix b/pkgs/applications/misc/googleearth/default.nix
index f8ba66c4197c..39e7c29d072f 100644
--- a/pkgs/applications/misc/googleearth/default.nix
+++ b/pkgs/applications/misc/googleearth/default.nix
@@ -34,11 +34,11 @@ let
   ];
 in
 stdenv.mkDerivation rec {
-  version = "7.1.4.1529";
+  version = "7.1.8.3036-r0";
   name = "googleearth-${version}";
 
   src = fetchurl {
-    url = "https://dl.google.com/earth/client/current/google-earth-stable_current_${arch}.deb";
+    url = "https://dl.google.com/linux/earth/deb/pool/main/g/google-earth-stable/google-earth-stable_${version}_${arch}.deb";
     inherit sha256;
   };
 
@@ -55,8 +55,8 @@ stdenv.mkDerivation rec {
     mv usr/* $out/
     rmdir usr
     mv * $out/
-    rm $out/bin/google-earth $out/opt/google/earth/free/google-earth
-    ln -s $out/opt/google/earth/free/googleearth $out/bin/google-earth
+    rm $out/bin/google-earth $out/opt/google/earth/free/google-earth $out/opt/google/earth/free/googleearth
+    ln -s $out/opt/google/earth/free/googleearth-bin $out/bin/google-earth
 
     patchelf --interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
       --set-rpath "${fullPath}:\$ORIGIN" \
