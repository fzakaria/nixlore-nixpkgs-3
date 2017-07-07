From: "Matt McHenry" <github@matt.mchenryfamily.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] openjdk 9: TODO disable infinality patches, at least to start
Date: Fri, 07 Jul 2017 00:29:48 +0000
Message-ID: <27194.patch.36bfeae90bf2@nixpkgs.nixlore.dev>
In-Reply-To: <27194@nixpkgs.nixlore.dev>
References: <27194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27194/commits/36bfeae90bf2e86b5d056d3f1dd55bd373d245ca
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the code being patched here seems to have changed substantially or
perhaps even disappeared altogether.  need to investigate whether
these patches are still relevant.
---
 pkgs/development/compilers/openjdk/9.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/openjdk/9.nix b/pkgs/development/compilers/openjdk/9.nix
index 28fd726b495d..1ea518e64594 100644
--- a/pkgs/development/compilers/openjdk/9.nix
+++ b/pkgs/development/compilers/openjdk/9.nix
@@ -4,7 +4,7 @@
 , libjpeg, giflib
 , setJavaClassPath
 , minimal ? false
-, enableInfinality ? true # font rendering patch
+#, enableInfinality ? true # font rendering patch
 , enableGnome2 ? true, gtk2, gnome_vfs, glib, GConf
 }:
 
@@ -90,9 +90,9 @@ let
       ./fix-java-home-jdk9.patch
       ./read-truststore-from-env-jdk9.patch
       ./currency-date-range-jdk8.patch
-    ] ++ lib.optionals (!minimal && enableInfinality) [
-      ./004_add-fontconfig.patch
-      ./005_enable-infinality.patch
+    #] ++ lib.optionals (!minimal && enableInfinality) [
+    #  ./004_add-fontconfig.patch
+    #  ./005_enable-infinality.patch
     ] ++ lib.optionals (!minimal && enableGnome2) [
       ./swing-use-gtk-jdk9.patch
     ];
