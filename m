From: "Alexander Ried" <ried@mytum.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tomcat5: remove since it's end of life
Date: Tue, 06 Sep 2016 00:20:39 +0000
Message-ID: <18341.patch.badfb8a12e55@nixpkgs.nixlore.dev>
In-Reply-To: <18341@nixpkgs.nixlore.dev>
References: <18341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18341/commits/badfb8a12e55b7a0225c476856d6bfba38fdd293
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Source is not available anymore.
---
 pkgs/servers/http/tomcat/5.0.nix | 17 -----------------
 pkgs/top-level/all-packages.nix  |  2 --
 2 files changed, 19 deletions(-)
 delete mode 100644 pkgs/servers/http/tomcat/5.0.nix

diff --git a/pkgs/servers/http/tomcat/5.0.nix b/pkgs/servers/http/tomcat/5.0.nix
deleted file mode 100644
index c15604cb0ae0..000000000000
--- a/pkgs/servers/http/tomcat/5.0.nix
+++ /dev/null
@@ -1,17 +0,0 @@
-{stdenv, fetchurl, jdk}:
-
-stdenv.mkDerivation {
-
-  name = "jakarta-tomcat-5.0.27";
-
-  builder = ./builder.sh;
-
-  src = fetchurl {
-    url = http://apache.essentkabel.com/jakarta/tomcat-5/v5.0.27/bin/jakarta-tomcat-5.0.27.tar.gz;
-    md5 = "b802ee042677e284bcf65738c7bdc3b6";
-  };
-
-  inherit jdk;
-}
-
-
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 36519102a5ff..7522b3f41e59 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10721,8 +10721,6 @@ in
 
   slurm-llnl-full = appendToName "full" (callPackage ../servers/computing/slurm { });
 
-  tomcat5 = callPackage ../servers/http/tomcat/5.0.nix { };
-
   tomcat6 = callPackage ../servers/http/tomcat/6.0.nix { };
 
   tomcat7 = callPackage ../servers/http/tomcat/7.0.nix { };
