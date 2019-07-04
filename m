From: "Tom McLaughlin" <tom@codedown.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/24] Respond to review
Date: Thu, 04 Jul 2019 22:53:32 +0000
Message-ID: <64319.patch.e08508ba4950@nixpkgs.nixlore.dev>
In-Reply-To: <64319@nixpkgs.nixlore.dev>
References: <64319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64319/commits/e08508ba495003e3784de94c4cef98ec9f1ef7a8
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/cling/default.nix            | 74 +++++++------------
 1 file changed, 26 insertions(+), 48 deletions(-)

diff --git a/pkgs/development/interpreters/cling/default.nix b/pkgs/development/interpreters/cling/default.nix
index 7cd236ae6c6e..de5c4bbc0235 100644
--- a/pkgs/development/interpreters/cling/default.nix
+++ b/pkgs/development/interpreters/cling/default.nix
@@ -27,8 +27,9 @@ let
   envToUse = clangStdenv;
 
   # For using cling as a library (i.e. with xeus-cling)
-  clingFull = envToUse.mkDerivation rec {
-    name = "cling";
+  clingUnwrapped = envToUse.mkDerivation rec {
+    pname = "cling";
+    version = "0.7";
 
     src = fetchgit {
       url = "http://root.cern.ch/git/clang.git";
@@ -43,64 +44,41 @@ let
       deepClone = true;
     };
 
-    configurePhase = ''
-      echo "add_llvm_external_project(cling)" >> tools/CMakeLists.txt
-    '';
-
     clingSrc = fetchgit {
       url = "https://github.com/root-project/cling.git";
       rev = "70163975eee5a76b45a1ca4016bfafebc9b57e07";
       sha256 = "1zwnpxbqk6c0694sdmcxymivnpfc7hl2by6411n6vjxinavlpqz4";
     };
 
-    buildInputs = [python git cmake libffi llvmPackages_5.llvm makeWrapper zlib];
-
-    buildPhase = ''
-      cp -r ${clingSrc} ./tools/cling
-      mkdir dist
-      mkdir build
-      cd build
-
-      # Note that -DCLING_INCLUDE_TESTS=ON causes the cling/tools targets to be built;
-      # see cling/tools/CMakeLists.txt
-      cmake .. \
-        -DCMAKE_INSTALL_PREFIX=$out \
-        -DCMAKE_BUILD_TYPE=Release \
-        "-DLLVM_TARGETS_TO_BUILD=host;NVPTX" \
-        -DLLVM_ENABLE_RTTI=ON \
-        -DCLING_INCLUDE_TESTS=ON
-
-      make -j8
+    preConfigure = ''
+      echo "add_llvm_external_project(cling)" >> tools/CMakeLists.txt
     '';
-  };
 
-  # For using Cling as a standalone executable
-  # (contains only the files in cling/tools/packaging/dist-files.txt)
-  clingStandalone = runCommand "cling-standalone" {} ''
-    cd ${clingFull}
+    nativeBuildInputs = [python git cmake makeWrapper];
+    buildInputs = [libffi llvmPackages_5.llvm zlib];
 
-    mkdir -p $out/bin
-    cp -r bin/cling $out/bin
+    preBuild = ''
+      cp -r $clingSrc ./tools/cling
+    '';
 
-    mkdir -p $out/lib
-    cp -r lib/clang $out/lib
+    cmakeFlags = [
+      "-DCMAKE_BUILD_TYPE=Release"
+      "-DLLVM_TARGETS_TO_BUILD=host;NVPTX"
+      "-DLLVM_ENABLE_RTTI=ON"
 
-    cp -r include $out
+      # Setting -DCLING_INCLUDE_TESTS=ON causes the cling/tools targets to be built;
+      # see cling/tools/CMakeLists.txt
+      "-DCLING_INCLUDE_TESTS=ON"
+    ];
+  };
 
-    mkdir -p $out/share
-    cp -r share/cling $out/share
+  cling = runCommand "cling-isolated" {
+    buildInputs = [makeWrapper];
+    inherit clingUnwrapped;
+  } ''
+    makeWrapper $cling/bin/cling $out/bin/cling \
+      --add-flags "${envToUse.lib.concatStringsSep " " (callPackage ./flags.nix {cling = clingUnwrapped;})}"
   '';
-
-  baseCling = if standalone then clingStandalone else clingFull;
-
 in
 
-if isolate then
-  runCommand (if standalone then "cling-standalone-isolated" else "cling-full-isolated") {
-    buildInputs = [makeWrapper];
-  } ''
-    makeWrapper ${baseCling}/bin/cling $out/bin/cling \
-      --add-flags "${envToUse.lib.concatStringsSep " " (callPackage ./flags.nix {cling = baseCling;})}"
-  ''
-else
-  baseCling
+cling // { unwrapped = clingUnwrapped; }
