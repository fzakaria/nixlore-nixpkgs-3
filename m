From: "Travis A. Everett" <travis.a.everett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/24] explain commented loglevel
Date: Thu, 23 Apr 2020 00:09:21 +0000
Message-ID: <85827.patch.b934618c1f24@nixpkgs.nixlore.dev>
In-Reply-To: <85827@nixpkgs.nixlore.dev>
References: <85827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85827/commits/b934618c1f2488c176a7d84333750c6f0d6022d4
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/misc/resholve/resholve-package.nix | 4 +++-
 pkgs/development/misc/resholve/resholve.nix         | 7 +++----
 pkgs/top-level/all-packages.nix                     | 2 +-
 3 files changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/misc/resholve/resholve-package.nix b/pkgs/development/misc/resholve/resholve-package.nix
index 4b0823a1d25b..1d4a04ed1806 100644
--- a/pkgs/development/misc/resholve/resholve-package.nix
+++ b/pkgs/development/misc/resholve/resholve-package.nix
@@ -117,7 +117,9 @@ let
     inherit pname version src;
     buildInputs = [ resholve ];
 
-    #LOGLEVEL="INFO";
+    # enable below for verbose debug info if needed
+    # supports default python.logging levels
+    # LOGLEVEL="INFO";
     preFixup = ''
       pushd "$out"
       ${builtins.concatStringsSep "\n" (makeCommands solutions)}
diff --git a/pkgs/development/misc/resholve/resholve.nix b/pkgs/development/misc/resholve/resholve.nix
index 20286947d51d..1ba2535fedcb 100644
--- a/pkgs/development/misc/resholve/resholve.nix
+++ b/pkgs/development/misc/resholve/resholve.nix
@@ -49,18 +49,17 @@ python27Packages.buildPythonApplication {
   '';
 
   installPhase = ''
-    install -Dm755 resholve $out/bin/
+    install -dm 755 resholve $out/bin/
     installManPage resholve.1
   '';
+
   inherit doCheck;
   checkInputs = [ bats ];
   RESHOLVE_PATH = "${stdenv.lib.makeBinPath [ file findutils gettext ]}";
 
-  
   checkPhase = ''
     # explicit interpreter for test suite
-    export INTERP="${bash}/bin/bash";
-    export PATH=$out/bin:$PATH
+    export INTERP="${bash}/bin/bash" PATH="$out/bin:$PATH"
     patchShebangs .
     ./test.sh
   '';
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0cea12f548f6..5ef09f7fad10 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6971,7 +6971,7 @@ in
 
   rescuetime = libsForQt5.callPackage ../applications/misc/rescuetime { };
 
-  resholve = recurseIntoAttrs (callPackage ../development/misc/resholve { });
+  resholve = callPackage ../development/misc/resholve { };
 
   reuse = callPackage ../tools/package-management/reuse { };
 
