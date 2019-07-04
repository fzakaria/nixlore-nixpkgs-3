From: "Tom McLaughlin" <tom@codedown.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/24] Fix build
Date: Thu, 04 Jul 2019 22:53:33 +0000
Message-ID: <64319.patch.5360f63f9811@nixpkgs.nixlore.dev>
In-Reply-To: <64319@nixpkgs.nixlore.dev>
References: <64319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64319/commits/5360f63f9811483fce135040114e0439b4e560d8
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/cling/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/interpreters/cling/default.nix b/pkgs/development/interpreters/cling/default.nix
index de5c4bbc0235..5331d4bfbb78 100644
--- a/pkgs/development/interpreters/cling/default.nix
+++ b/pkgs/development/interpreters/cling/default.nix
@@ -52,15 +52,13 @@ let
 
     preConfigure = ''
       echo "add_llvm_external_project(cling)" >> tools/CMakeLists.txt
+      cp -r $clingSrc ./tools/cling
+      chmod -R a+w ./tools/cling
     '';
 
     nativeBuildInputs = [python git cmake makeWrapper];
     buildInputs = [libffi llvmPackages_5.llvm zlib];
 
-    preBuild = ''
-      cp -r $clingSrc ./tools/cling
-    '';
-
     cmakeFlags = [
       "-DCMAKE_BUILD_TYPE=Release"
       "-DLLVM_TARGETS_TO_BUILD=host;NVPTX"
@@ -76,7 +74,7 @@ let
     buildInputs = [makeWrapper];
     inherit clingUnwrapped;
   } ''
-    makeWrapper $cling/bin/cling $out/bin/cling \
+    makeWrapper $clingUnwrapped/bin/cling $out/bin/cling \
       --add-flags "${envToUse.lib.concatStringsSep " " (callPackage ./flags.nix {cling = clingUnwrapped;})}"
   '';
 in
