From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Removes roadsend (broken)
Date: Mon, 17 Nov 2014 22:48:50 +0000
Message-ID: <5022.patch.15eec14f3af0@nixpkgs.nixlore.dev>
In-Reply-To: <5022@nixpkgs.nixlore.dev>
References: <5022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5022/commits/15eec14f3af049a4dec7cd1987d3cb2f18d2b39c
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/roadsend/default.nix            | 40 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 2 files changed, 42 deletions(-)
 delete mode 100644 pkgs/development/compilers/roadsend/default.nix

diff --git a/pkgs/development/compilers/roadsend/default.nix b/pkgs/development/compilers/roadsend/default.nix
deleted file mode 100644
index f17cbbbda9a5..000000000000
--- a/pkgs/development/compilers/roadsend/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{ composableDerivation, fetchurl, bigloo, curl, fcgi ? null, libxml2 ? null, mysql ? null }:
-
-let edf = composableDerivation.edf; in
-
-composableDerivation.composableDerivation {} {
-  name = "roadsend-2.9.3";
-  
-  buildInputs = [bigloo curl];
-  
-  flags = edf { name = "pcre"; }
-       // edf { name = "fcgi"; enable = { inherit fcgi; }; }
-       // edf { name = "xml"; enable = { buildInputs = [ libxml2 ]; }; }
-       // edf { name = "mysql"; enable = { buildInputs = [ mysql ]; }; }
-       // edf { name = "odbc"; };
-       # // edf { name = "gtk"} }
-       # // edf { name = "gtk2", enable = { buildInputs = [ mysql ]; } }
-
-  cfg = {
-    pcreSupport = true;
-    fcgiSupport = true;
-    xmlSupport = true;
-    mysqlSupport = true;
-  };
-  
-  src = fetchurl {
-    url = "http://code.roadsend.com/snaps/roadsend-php-20081210.tar.bz2";
-    sha256 = "0yhpiik0dyayd964wvn2k0cq7b1gihx1k3qx343r2l7lla4mapsx";
-  };
-
-  # tell pcc where to find the fastcgi library 
-  postInstall = " sed -e \"s=(ldflags fastcgi.*=(ldflags -l fastcgi -L \$fcgi)=\" -i \$out/etc/pcc.conf ";
-  
-  meta = {
-    description = "A PHP to C compiler";
-    homepage = http://www.roadsend.com;
-    # you can choose one of the following licenses: 
-    # Runtime license is LPGL 2.1
-    license = ["GPL2"];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 97cd824246d6..70aa2e744258 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3777,8 +3777,6 @@ let
     ocaml = ocaml_3_08_0;
   };
 
-  roadsend = callPackage ../development/compilers/roadsend { };
-
   rustc       = callPackage ../development/compilers/rustc/0.12.nix {};
   rustcMaster = callPackage ../development/compilers/rustc/head.nix {};
 
