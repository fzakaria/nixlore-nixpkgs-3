From: "Michael Lingelbach" <m.j.lbach@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] update
Date: Fri, 01 May 2020 09:36:49 +0000
Message-ID: <86453.patch.2fd340bbf906@nixpkgs.nixlore.dev>
In-Reply-To: <86453@nixpkgs.nixlore.dev>
References: <86453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86453/commits/2fd340bbf9069089e7f3844cf00de432e975e420
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/ray/default.nix | 18 ++++--------------
 1 file changed, 4 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/ray/default.nix b/pkgs/development/python-modules/ray/default.nix
index d89a447bea9f..3f169038173d 100644
--- a/pkgs/development/python-modules/ray/default.nix
+++ b/pkgs/development/python-modules/ray/default.nix
@@ -20,22 +20,12 @@ buildPythonPackage {
   };
 
   postFixup =
-    let
-      # rpaths we only need to add if CUDA is enabled.
-
-      libpaths = [
-        stdenv.cc.cc.lib
-        zlib
-      ];
-
-      rpath = stdenv.lib.makeLibraryPath (libpaths);
-    in
       lib.optionalString stdenv.isLinux ''
         patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" ./_build/pip_packages/lib/python3.7/site-packages/ray/core/src/ray/thirdparty/redis/src/redis-server
-        patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" ./_build/pip_packages/lib/python3.7/site-packages/ray/core/src/ray/gcs/gcs_server
-        patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" ./_build/pip_packages/lib/python3.7/site-packages/ray/core/src/ray/raylet/raylet
-        patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" ./_build/pip_packages/lib/python3.7/site-packages/ray/core/src/ray/raylet/raylet_monitor
-        patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" ./_build/pip_packages/lib/python3.7/site-packages/ray/core/src/plasma/plasma_store_server
+        patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" $out/${python.sitePackages}/ray/core/src/ray/gcs/gcs_server
+        patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" $out/${python.sitePackages}/ray/core/src/ray/raylet/raylet
+        patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" $out/${python.sitePackages}/ray/core/src/ray/raylet/raylet_monitor
+        patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" $out/${python.sitePackages}/ray/core/src/plasma/plasma_store_server
       '';
 
 
