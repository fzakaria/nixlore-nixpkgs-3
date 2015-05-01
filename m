From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Delete redundant docutils expression
Date: Fri, 01 May 2015 18:15:54 +0000
Message-ID: <7656.patch.78a877bef1e7@nixpkgs.nixlore.dev>
In-Reply-To: <7656@nixpkgs.nixlore.dev>
References: <7656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7656/commits/78a877bef1e7914b8a5506a5cb33cd70b9c5f3f5
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`development/tools/documentation/docutils` is also provided
by `pythonPackages`; use that instead.
---
 .../tools/documentation/docutils/default.nix  | 27 -------------------
 pkgs/top-level/all-packages.nix               |  4 +--
 2 files changed, 1 insertion(+), 30 deletions(-)
 delete mode 100644 pkgs/development/tools/documentation/docutils/default.nix

diff --git a/pkgs/development/tools/documentation/docutils/default.nix b/pkgs/development/tools/documentation/docutils/default.nix
deleted file mode 100644
index cd01cf059d6f..000000000000
--- a/pkgs/development/tools/documentation/docutils/default.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-a :  
-let 
-  fetchurl = a.fetchurl;
-
-  version = a.lib.attrByPath ["version"] "0.11" a;
-  buildInputs = with a; [
-    python pil makeWrapper
-  ];
-in
-rec {
-  src = fetchurl {
-    url = "http://prdownloads.sourceforge.net/docutils/docutils-${version}.tar.gz";
-    sha256 = "1jbybs5a396nrjy9m13pgvsxdwaj7jw7nsawkhl4fi1nvxm1dx4s";
-  };
-
-  inherit buildInputs;
-  configureFlags = [];
-
-  /* doConfigure should be removed if not needed */
-  phaseNames = ["installPythonPackage" "wrapBinContentsPython"];
-      
-  name = "python-docutils-" + version;
-  meta = {
-    description = "Processor of ReStructured Text";
-  };
-}
-  
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9936330936c2..ce16006fa836 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5150,9 +5150,7 @@ let
       binutils = binutils;
     };
 
-  docutils = builderDefsPackage (import ../development/tools/documentation/docutils) {
-    inherit python pil makeWrapper;
-  };
+  docutils = pythonPackages.docutils;
 
   doxygen = callPackage ../development/tools/documentation/doxygen {
     qt4 = null;
