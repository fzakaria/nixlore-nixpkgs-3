From: "Tim Steinbach" <tim@nequissimus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/29] Remove jing
Date: Fri, 04 Nov 2016 02:11:54 +0000
Message-ID: <20142.patch.7329435fabee@nixpkgs.nixlore.dev>
In-Reply-To: <20142@nixpkgs.nixlore.dev>
References: <20142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20142/commits/7329435fabee51840edbf2435b250a8dd5107eb0
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No longer exists
---
 pkgs/tools/text/xml/jing/default.nix      | 22 ----------------------
 pkgs/tools/text/xml/jing/unzip-builder.sh | 14 --------------
 pkgs/top-level/all-packages.nix           |  2 --
 3 files changed, 38 deletions(-)
 delete mode 100644 pkgs/tools/text/xml/jing/default.nix
 delete mode 100755 pkgs/tools/text/xml/jing/unzip-builder.sh

diff --git a/pkgs/tools/text/xml/jing/default.nix b/pkgs/tools/text/xml/jing/default.nix
deleted file mode 100644
index 5737fff14f5d..000000000000
--- a/pkgs/tools/text/xml/jing/default.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{ stdenv, fetchurl, unzip, jre }:
-
-stdenv.mkDerivation {
-  name = "jing-20091111";
-  builder = ./unzip-builder.sh;
-
-  src = fetchurl {
-    url = https://jing-trang.googlecode.com/files/jing-20091111.zip;
-    sha256 = "134h2r22r64v5yk4v8mhl6r893dlw5vzx9daf2sj2mbbma004sap";
-  };
-
-  inherit unzip jre;
-
-  meta = with stdenv.lib; {
-    description = "A RELAX NG validator in Java";
-    # The homepage is www.thaiopensource.com, but it links to googlecode.com
-    # for downloads and call it the "project site".
-    homepage = http://www.thaiopensource.com/relaxng/jing.html;
-    platforms = platforms.linux;
-    maintainers = [ maintainers.bjornfor ];
-  };
-}
diff --git a/pkgs/tools/text/xml/jing/unzip-builder.sh b/pkgs/tools/text/xml/jing/unzip-builder.sh
deleted file mode 100755
index c02920e5a69b..000000000000
--- a/pkgs/tools/text/xml/jing/unzip-builder.sh
+++ /dev/null
@@ -1,14 +0,0 @@
-set -e
-source $stdenv/setup
-
-$unzip/bin/unzip $src
-mkdir -p $out
-mv $name/* $out
-
-cat > "$out/bin/jing" <<EOF
-#! $SHELL
-export JAVA_HOME="$jre"
-exec "$jre/bin/java" -jar "$out/bin/jing.jar" "\$@"
-EOF
-
-chmod a+x "$out/bin/jing"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 62d605e2728b..a8b4295f013a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2236,8 +2236,6 @@ in
 
   jhead = callPackage ../tools/graphics/jhead { };
 
-  jing = callPackage ../tools/text/xml/jing { };
-
   jmespath = callPackage ../development/tools/jmespath { };
 
   jmtpfs = callPackage ../tools/filesystems/jmtpfs { };
