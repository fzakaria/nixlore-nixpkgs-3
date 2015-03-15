From: "Luis G. Torres" <lgtorres42@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Cleaned up swt derivation
Date: Sun, 15 Mar 2015 04:09:48 +0000
Message-ID: <6815.patch.d1cf37eeb76d@nixpkgs.nixlore.dev>
In-Reply-To: <6815@nixpkgs.nixlore.dev>
References: <6815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6815/commits/d1cf37eeb76dd1eb2ec731cc09aef3f8ce84f7db
X-GitHub-Login: giogadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/java/swt/default.nix            | 28 +++++++++----------
 1 file changed, 13 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/libraries/java/swt/default.nix b/pkgs/development/libraries/java/swt/default.nix
index e2870de05bcf..d942dd7b692f 100644
--- a/pkgs/development/libraries/java/swt/default.nix
+++ b/pkgs/development/libraries/java/swt/default.nix
@@ -7,21 +7,19 @@
 }:
 
 let
-  metadata =
-    if stdenv.isLinux then
-      if stdenv.isx86_64 then
-        { platform = "gtk-linux-x86_64";
-          sha256 = "0hq48zfqx2p0fqr0rlabnz2pdj0874k19918a4dbj0fhzkhrh959"; }
-      else if stdenv.isi686 then
-             { platform = "gtk-linux-x86";
-               sha256 = "10si8kmc7c9qmbpzs76609wkfb784pln3qpmra73gb3fbk7z8caf"; }
-           else { }
-    else if stdenv.isDarwin then
-           if stdenv.isx86_64 then
-             { platform = "cocoa-macosx-x86_64";
-               sha256 = "1565gg63ssrl04fh355vf9mnmq8qwwki3zpc3ybm7bylgkfwc9h4"; }
-           else { }
-         else { };
+  platformMap = {
+    "x86_64-linux" =
+      { platform = "gtk-linux-x86_64";
+        sha256 = "0hq48zfqx2p0fqr0rlabnz2pdj0874k19918a4dbj0fhzkhrh959"; };
+    "i686-linux" =
+      { platform = "gtk-linux-x86";
+        sha256 = "10si8kmc7c9qmbpzs76609wkfb784pln3qpmra73gb3fbk7z8caf"; };
+    "x86_64-darwin" =
+      { platform = "cocoa-macosx-x86_64";
+        sha256 = "1565gg63ssrl04fh355vf9mnmq8qwwki3zpc3ybm7bylgkfwc9h4"; };
+  };
+
+  metadata = assert platformMap ? ${stdenv.system}; platformMap.${stdenv.system};
 
 in stdenv.mkDerivation rec {
   version = "3.7.2";
