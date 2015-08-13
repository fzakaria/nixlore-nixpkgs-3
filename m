From: "Thomas Strobel" <ts468@cam.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] oraclejdk: enable automated download of source packages
Date: Thu, 13 Aug 2015 13:10:04 +0000
Message-ID: <9234.patch.2f8c6ef1ff24@nixpkgs.nixlore.dev>
In-Reply-To: <9234@nixpkgs.nixlore.dev>
References: <9234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9234/commits/2f8c6ef1ff24c7660d0fb4e2b952449dfe99ab7a
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The license of the oraclejdk{7,7psu,8} packages have been changed to the "Oracle
Binary Code License Agreement for the Java SE Platform Products and JavaFX".
The packages can now only be installed once the license is accepted, e.g.,
within the "nixos/modules/misc/licenses.nix" module. In return, the packages are
downloaded automatically without user intervention.
---
 .../compilers/oraclejdk/jdk-linux-base.nix    | 28 +++++++++----------
 .../compilers/oraclejdk/jdk7-linux.nix        |  6 ++--
 .../compilers/oraclejdk/jdk7psu-linux.nix     |  6 ++--
 .../compilers/oraclejdk/jdk8-linux.nix        |  6 ++--
 4 files changed, 23 insertions(+), 23 deletions(-)

diff --git a/pkgs/development/compilers/oraclejdk/jdk-linux-base.nix b/pkgs/development/compilers/oraclejdk/jdk-linux-base.nix
index 35ee1a04a268..bf06f09397d4 100644
--- a/pkgs/development/compilers/oraclejdk/jdk-linux-base.nix
+++ b/pkgs/development/compilers/oraclejdk/jdk-linux-base.nix
@@ -1,16 +1,16 @@
 { productVersion
 , patchVersion
-, downloadUrl
+, url_i686
+, url_x86_64
 , sha256_i686
 , sha256_x86_64
-, jceName
-, jceDownloadUrl
+, urlJCE
 , sha256JCE
 }:
 
 { swingSupport ? true
 , stdenv
-, requireFile
+, fetchurl
 , unzip
 , file
 , xlibs ? null
@@ -51,10 +51,10 @@ let
 
   jce =
     if installjce then
-      requireFile {
-        name = jceName;
-        url = jceDownloadUrl;
+      fetchurl {
+        url = urlJCE;
         sha256 = sha256JCE;
+        curlOpts = "-H \`echo 'Cookie: oraclelicense=accept-securebackup-cookie'\`";
       }
     else
       "";
@@ -66,16 +66,16 @@ let result = stdenv.mkDerivation rec {
 
   src =
     if stdenv.system == "i686-linux" then
-      requireFile {
-        name = "jdk-${productVersion}u${patchVersion}-linux-i586.tar.gz";
-        url = downloadUrl;
+      fetchurl {
+        url = url_i686;
         sha256 = sha256_i686;
+        curlOpts = "-H 'Cookie: oraclelicense=accept-securebackup-cookie'";
       }
     else if stdenv.system == "x86_64-linux" then
-      requireFile {
-        name = "jdk-${productVersion}u${patchVersion}-linux-x64.tar.gz";
-        url = downloadUrl;
+      fetchurl {
+        url = url_x86_64;
         sha256 = sha256_x86_64;
+        curlOpts = "-H 'Cookie: oraclelicense=accept-securebackup-cookie'";
       }
     else
       abort "jdk requires i686-linux or x86_64 linux";
@@ -182,6 +182,6 @@ let result = stdenv.mkDerivation rec {
 
   passthru.home = result;
 
-  meta.license = stdenv.lib.licenses.unfree;
+  meta.license = stdenv.lib.licenses.oraclejavabcl;
 
 }; in result
diff --git a/pkgs/development/compilers/oraclejdk/jdk7-linux.nix b/pkgs/development/compilers/oraclejdk/jdk7-linux.nix
index 730b3b569c61..fd5d78902607 100644
--- a/pkgs/development/compilers/oraclejdk/jdk7-linux.nix
+++ b/pkgs/development/compilers/oraclejdk/jdk7-linux.nix
@@ -1,10 +1,10 @@
 import ./jdk-linux-base.nix {
   productVersion = "7";
   patchVersion = "79";
-  downloadUrl = http://www.oracle.com/technetwork/java/javase/downloads/jdk7-downloads-1880260.html;
+  url_i686 = http://download.oracle.com/otn-pub/java/jdk/7u79-b15/jdk-7u79-linux-i586.tar.gz;
+  url_x86_64 = http://download.oracle.com/otn-pub/java/jdk/7u79-b15/jdk-7u79-linux-x64.tar.gz;
   sha256_i686 = "1hv9bmj08y8gavhhkip5w5dg96b1dy4sc2cidpjcbwpb2mzh5lhs";
   sha256_x86_64 = "140xl5kfdrlmh8wh2x3j23x53dbil8qxsvc7gf3138mz4805vmr9";
-  jceName = "UnlimitedJCEPolicyJDK7.zip";
-  jceDownloadUrl = http://www.oracle.com/technetwork/java/javase/downloads/jce-7-download-432124.html;
+  urlJCE = http://download.oracle.com/otn-pub/java/jce/7/UnlimitedJCEPolicyJDK7.zip;
   sha256JCE = "7a8d790e7bd9c2f82a83baddfae765797a4a56ea603c9150c87b7cdb7800194d";
 }
diff --git a/pkgs/development/compilers/oraclejdk/jdk7psu-linux.nix b/pkgs/development/compilers/oraclejdk/jdk7psu-linux.nix
index 311f07e8e45b..b79fec81c1bf 100644
--- a/pkgs/development/compilers/oraclejdk/jdk7psu-linux.nix
+++ b/pkgs/development/compilers/oraclejdk/jdk7psu-linux.nix
@@ -1,10 +1,10 @@
 import ./jdk-linux-base.nix {
   productVersion = "7";
   patchVersion = "80";
-  downloadUrl = http://www.oracle.com/technetwork/java/javase/downloads/jdk7-downloads-1880260.html;
+  url_i686 = http://download.oracle.com/otn-pub/java/jdk/7u80-b15/jdk-7u80-linux-i586.tar.gz;
+  url_x86_64 = http://download.oracle.com/otn-pub/java/jdk/7u80-b15/jdk-7u80-linux-x64.tar.gz;
   sha256_i686 = "1fjpm8pa74c4vgv93lnky6pd3igln56yxdn4kbhgcg12lwc17vcx";
   sha256_x86_64 = "08wn62sammvsvlqac0n8grrikl0ykh9ikqdy823i2mcnccqsgnds";
-  jceName = "UnlimitedJCEPolicyJDK7.zip";
-  jceDownloadUrl = http://www.oracle.com/technetwork/java/javase/downloads/jce-7-download-432124.html;
+  urlJCE = http://download.oracle.com/otn-pub/java/jce/7/UnlimitedJCEPolicyJDK7.zip;
   sha256JCE = "7a8d790e7bd9c2f82a83baddfae765797a4a56ea603c9150c87b7cdb7800194d";
 }
diff --git a/pkgs/development/compilers/oraclejdk/jdk8-linux.nix b/pkgs/development/compilers/oraclejdk/jdk8-linux.nix
index b92521a044aa..a1dbb93482fd 100644
--- a/pkgs/development/compilers/oraclejdk/jdk8-linux.nix
+++ b/pkgs/development/compilers/oraclejdk/jdk8-linux.nix
@@ -1,10 +1,10 @@
 import ./jdk-linux-base.nix {
   productVersion = "8";
   patchVersion = "51";
-  downloadUrl = http://www.oracle.com/technetwork/java/javase/downloads/jdk8-downloads-2133151.html;
+  url_i686 = http://download.oracle.com/otn-pub/java/jdk/8u51-b16/jdk-8u51-linux-i586.tar.gz;
+  url_x86_64 = http://download.oracle.com/otn-pub/java/jdk/8u51-b16/jdk-8u51-linux-x64.tar.gz;
   sha256_i686 = "0awzgs090n2cj6a5mlla0pgxk0y6aslhm6024pqrnxgai1fkmm1z";
   sha256_x86_64 = "1wggrcr2gjwkv5bawgcw86h6rhyzw0jphxm1sfwcvhjirh99056p";
-  jceName = "jce_policy-8.zip";
-  jceDownloadUrl = http://www.oracle.com/technetwork/java/javase/downloads/jce8-download-2133166.html;
+  urlJCE = http://download.oracle.com/otn-pub/java/jce/8/jce_policy-8.zip;
   sha256JCE = "0n8b6b8qmwb14lllk2lk1q1ahd3za9fnjigz5xn65mpg48whl0pk";
 }
