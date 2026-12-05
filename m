From: "highghlow" <highghlow@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] mcst.lcc: fix c++ compilation
Date: Sat, 05 Dec 2026 09:45:05 +0000
Message-ID: <597868.patch.ccaffd2e2044@nixpkgs.nixlore.dev>
In-Reply-To: <597868@nixpkgs.nixlore.dev>
References: <597868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597868/commits/ccaffd2e20448ab819c08d618b42634f6f101acb
X-GitHub-Login: highghlow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205094505.UcYlk0zirmTtJJxnIvG4aw-gJZ6FmIDCZShmpP4EtyI@z>

---
 pkgs/development/mcst/lcc/default.nix | 36 +++++++++++++++++++++------
 1 file changed, 28 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/mcst/lcc/default.nix b/pkgs/development/mcst/lcc/default.nix
index 7cdc996c4e5a..be3c4cd8910f 100644
--- a/pkgs/development/mcst/lcc/default.nix
+++ b/pkgs/development/mcst/lcc/default.nix
@@ -323,17 +323,30 @@ let
           --replace-fail "/bin/bash" "${runtimeShell}"
 
         mkdir -p $out/lib
-        bash lib/compiler_rt-11.1.0/build.sh ${args}
-        bash lib/GNU/build_libgcc.sh STAGE=1 ${args}
-        bash lib/GNU/build_libgcc.sh STAGE=2 ${args}
-        bash lib/GNU/build_libgcc.sh STAGE=3 ${args}
-        bash lib/GNU/build_libquadmath.sh ${args}
-        bash lib/GNU/build_libstdc++.sh ${argsCxx}
+
+        for step in \
+          "lib/compiler_rt-11.1.0/build.sh ${args}" \
+          "lib/GNU/build_libgcc.sh STAGE=1 ${args}" \
+          "lib/GNU/build_libgcc.sh STAGE=2 ${args}" \
+          "lib/GNU/build_libgcc.sh STAGE=3 ${args}" \
+          "lib/GNU/build_libquadmath.sh ${args}" \
+          "lib/GNU/build_libstdc++.sh ${argsCxx}"; do
+          bash $step
+          rm -rf TMP-INSTALL _log build
+        done
 
         mkdir -p $libcxx/nix-support
-        echo "-isystem $libcxx/include" > $libcxx/nix-support/libcxx-cxxflags
+
+        echo "-isystem $libcxx/include -isystem $libcxx/include/e2k-mcst-linux-gnu/ptr64" > $libcxx/nix-support/libcxx-cxxflags
         echo "-L$lib/lib -rpath $lib/lib -lstdc++" > $libcxx/nix-support/libcxx-ldflags
       '';
+
+    # HACK to stop fixupPhase from messing
+    # with my precious include/
+    preFixup = ''
+      moveToOutput() { :; }
+    '';
+
     meta = with lib; {
       homepage = "https://dev.mcst.ru/";
       description = "Elbrus libraries for ${sources.archName}";
@@ -357,7 +370,14 @@ let
     paths = [ lcc-base ];
     nativeBuildInputs = [ makeWrapper ];
     postBuild = ''
-      for prog in $out/bin/{lcc,cpp,l++,lfortran}; do
+      wrapProgram $out/bin/l++ \
+        --add-flags "-L${lcc-libs.lib}/lib/" \
+        --add-flags "-isystem ${lcc-libs}/include/" \
+        --add-flags "-isystem ${lcc-libs}/include/e2k-mcst-linux-gnu/ptr64/" \
+        --add-flags "-isystem ${lcc-libs.libcxx}/include/" \
+        --add-flags "-isystem ${lcc-libs.libcxx}/include/e2k-mcst-linux-gnu/ptr64/"
+
+      for prog in $out/bin/{lcc,cpp,lfortran}; do
         wrapProgram $prog \
           --add-flags "-L${lcc-libs.lib}/lib/" \
           --add-flags "-isystem ${lcc-libs}/include/" \
