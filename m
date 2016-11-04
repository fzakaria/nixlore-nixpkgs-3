From: "Tim Steinbach" <tim@nequissimus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/29] Remove trang
Date: Fri, 04 Nov 2016 02:11:55 +0000
Message-ID: <20142.patch.6dd1796b0e8d@nixpkgs.nixlore.dev>
In-Reply-To: <20142@nixpkgs.nixlore.dev>
References: <20142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20142/commits/6dd1796b0e8da311ffecca632bb19e085847f2cd
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Source no longer exists
---
 pkgs/tools/text/xml/trang/builder.sh  | 15 ---------------
 pkgs/tools/text/xml/trang/default.nix | 24 ------------------------
 pkgs/top-level/all-packages.nix       |  2 --
 3 files changed, 41 deletions(-)
 delete mode 100644 pkgs/tools/text/xml/trang/builder.sh
 delete mode 100644 pkgs/tools/text/xml/trang/default.nix

diff --git a/pkgs/tools/text/xml/trang/builder.sh b/pkgs/tools/text/xml/trang/builder.sh
deleted file mode 100644
index 9fe712360bab..000000000000
--- a/pkgs/tools/text/xml/trang/builder.sh
+++ /dev/null
@@ -1,15 +0,0 @@
-source $stdenv/setup
-
-mkdir -p $out/jars
-unzip -j $src '*/trang.jar'
-cp -p *.jar $out/jars
-
-mkdir -p $out/bin
-
-cat >> $out/bin/trang <<EOF
-#! $SHELL
-export JAVA_HOME=$jre
-exec $jre/bin/java -jar $out/jars/trang.jar "\$@"
-EOF
-
-chmod a+x $out/bin/trang
diff --git a/pkgs/tools/text/xml/trang/default.nix b/pkgs/tools/text/xml/trang/default.nix
deleted file mode 100644
index 952dcfedc0fd..000000000000
--- a/pkgs/tools/text/xml/trang/default.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{ stdenv, fetchurl, unzip, jre }:
-
-stdenv.mkDerivation {
-  name = "trang-20091111";
-  builder = ./builder.sh;
-
-  src = fetchurl {
-    url = https://jing-trang.googlecode.com/files/trang-20091111.zip;
-    sha256 = "16551j63n2y3w9lc7krjazddsab7xvdymbss4rdvx3liz4sg18yq";
-  };
-
-  inherit jre;
-
-  buildInputs = [ unzip ];
-
-  meta = with stdenv.lib; {
-    description = "Multi-format schema converter based on RELAX NG";
-    # The homepage is www.thaiopensource.com, but it links to googlecode.com
-    # for downloads and call it the "project site".
-    homepage = http://www.thaiopensource.com/relaxng/trang.html;
-    platforms = platforms.linux;
-    maintainers = [ maintainers.bjornfor ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a8b4295f013a..4f49dae92bfe 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4103,8 +4103,6 @@ in
 
   tradcpp = callPackage ../development/tools/tradcpp { };
 
-  trang = callPackage ../tools/text/xml/trang { };
-
   tre = callPackage ../development/libraries/tre { };
 
   ts = callPackage ../tools/system/ts { };
