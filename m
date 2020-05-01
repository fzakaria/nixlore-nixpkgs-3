From: "Michael Lingelbach" <m.j.lbach@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Add dependencies
Date: Fri, 01 May 2020 09:36:50 +0000
Message-ID: <86453.patch.84bed67dd538@nixpkgs.nixlore.dev>
In-Reply-To: <86453@nixpkgs.nixlore.dev>
References: <86453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86453/commits/84bed67dd5388bbf1e05d298c1621bba57ca5748
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ray/default.nix            | 26 +++++--------------
 1 file changed, 7 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/python-modules/ray/default.nix b/pkgs/development/python-modules/ray/default.nix
index 3f169038173d..df759971ad7b 100644
--- a/pkgs/development/python-modules/ray/default.nix
+++ b/pkgs/development/python-modules/ray/default.nix
@@ -10,36 +10,24 @@
 }:
 
 
-buildPythonPackage {
+buildPythonPackage rec {
   pname = "ray";
   version = "0.8.4";
+  format = "wheel";
 
   src = fetchPypi {
-    inherit pname version;
+    inherit pname version wheel;
     sha256 = "1pzgj85c6g8vr3dq215cd1y2pn8pxc6wa7mjd9m0zrglr1qwwhdz";
-  };
-
-  postFixup =
-      lib.optionalString stdenv.isLinux ''
-        patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" ./_build/pip_packages/lib/python3.7/site-packages/ray/core/src/ray/thirdparty/redis/src/redis-server
-        patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" $out/${python.sitePackages}/ray/core/src/ray/gcs/gcs_server
-        patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" $out/${python.sitePackages}/ray/core/src/ray/raylet/raylet
-        patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" $out/${python.sitePackages}/ray/core/src/ray/raylet/raylet_monitor
-        patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" $out/${python.sitePackages}/ray/core/src/plasma/plasma_store_server
-      '';
+    python = "cp37";
+    platform = "manylinux1_x86_64";
 
-
-  pythonImportsCheck = [
-    "ray"
-  ];
+  };
 
   meta = with stdenv.lib; {
-    description = "A system for parallel and distributed Python that unifies "
-      "the ML ecosystem.";
+    description = "A system for parallel and distributed Python that unifies the ML ecosystem.";
     homepage = https://ray.io;
     license = licenses.asl20;
     maintainers = with maintainers; [ mjlbach ];
     platforms = [ "x86_64-linux" ];
-    broken = stdenv.isDarwin;
   };
 }
