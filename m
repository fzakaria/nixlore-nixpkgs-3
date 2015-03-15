From: "Luis G. Torres" <lgtorres42@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Added Darwin case for java.swt. This still can't be built on Darwin, but at least this derivation won't cause nix-env -qas to crash on Darwin.
Date: Sun, 15 Mar 2015 04:09:47 +0000
Message-ID: <6815.patch.e8d85753cf94@nixpkgs.nixlore.dev>
In-Reply-To: <6815@nixpkgs.nixlore.dev>
References: <6815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6815/commits/e8d85753cf94ffbf00b6091f51c745f8f07b06fd
X-GitHub-Login: giogadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/java/swt/default.nix            | 24 ++++++++++++++-----
 1 file changed, 18 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/libraries/java/swt/default.nix b/pkgs/development/libraries/java/swt/default.nix
index 795062f12d5f..e2870de05bcf 100644
--- a/pkgs/development/libraries/java/swt/default.nix
+++ b/pkgs/development/libraries/java/swt/default.nix
@@ -6,11 +6,23 @@
 , libsoup
 }:
 
-let metadata = if stdenv.system == "i686-linux"
-               then { arch = "x86"; sha256 = "10si8kmc7c9qmbpzs76609wkfb784pln3qpmra73gb3fbk7z8caf"; }
-               else if stdenv.system == "x86_64-linux"
-                    then { arch = "x86_64"; sha256 = "0hq48zfqx2p0fqr0rlabnz2pdj0874k19918a4dbj0fhzkhrh959"; }
-                    else { };
+let
+  metadata =
+    if stdenv.isLinux then
+      if stdenv.isx86_64 then
+        { platform = "gtk-linux-x86_64";
+          sha256 = "0hq48zfqx2p0fqr0rlabnz2pdj0874k19918a4dbj0fhzkhrh959"; }
+      else if stdenv.isi686 then
+             { platform = "gtk-linux-x86";
+               sha256 = "10si8kmc7c9qmbpzs76609wkfb784pln3qpmra73gb3fbk7z8caf"; }
+           else { }
+    else if stdenv.isDarwin then
+           if stdenv.isx86_64 then
+             { platform = "cocoa-macosx-x86_64";
+               sha256 = "1565gg63ssrl04fh355vf9mnmq8qwwki3zpc3ybm7bylgkfwc9h4"; }
+           else { }
+         else { };
+
 in stdenv.mkDerivation rec {
   version = "3.7.2";
   fullVersion = "${version}-201202080800";
@@ -22,7 +34,7 @@ in stdenv.mkDerivation rec {
   # releases of SWT.  So we just grab a binary release and extract
   # "src.zip" from that.
   src = fetchurl {
-    url = "http://archive.eclipse.org/eclipse/downloads/drops/R-${fullVersion}/${name}-gtk-linux-${metadata.arch}.zip";
+    url = "http://archive.eclipse.org/eclipse/downloads/drops/R-${fullVersion}/${name}-${metadata.platform}.zip";
     sha256 = metadata.sha256;
   };
 
