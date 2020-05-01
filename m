From: "Michael Lingelbach" <m.j.lbach@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] Ray: init at 0.8.4
Date: Fri, 01 May 2020 09:36:46 +0000
Message-ID: <86453.patch.012ef02abf81@nixpkgs.nixlore.dev>
In-Reply-To: <86453@nixpkgs.nixlore.dev>
References: <86453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86453/commits/012ef02abf8115f672298c36c18747901af0ff13
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ray/default.nix            | 57 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/development/python-modules/ray/default.nix

diff --git a/pkgs/development/python-modules/ray/default.nix b/pkgs/development/python-modules/ray/default.nix
new file mode 100644
index 000000000000..dc0f359a4650
--- /dev/null
+++ b/pkgs/development/python-modules/ray/default.nix
@@ -0,0 +1,57 @@
+{ stdenv
+, lib
+, fetchurl
+, buildPythonPackage
+, mock
+, fetchPypi
+, wheel
+, python
+, symlinkJoin
+}:
+
+
+buildPythonPackage {
+  pname = "ray";
+  version = "0.8.4";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1pzgj85c6g8vr3dq215cd1y2pn8pxc6wa7mjd9m0zrglr1qwwhdz";
+  };
+
+  postFixup =
+    let
+      # rpaths we only need to add if CUDA is enabled.
+
+      libpaths = [
+        stdenv.cc.cc.lib
+        zlib
+      ];
+
+      rpath = stdenv.lib.makeLibraryPath (libpaths);
+    in
+    lib.optionalString stdenv.isLinux ''
+      patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" ./_build/pip_packages/lib/python3.7/site-packages/ray/core/src/ray/thirdparty/redis/src/redis-server
+      patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" ./_build/pip_packages/lib/python3.7/site-packages/ray/core/src/ray/gcs/gcs_server
+      patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" ./_build/pip_packages/lib/python3.7/site-packages/ray/core/src/ray/raylet/raylet
+      patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" ./_build/pip_packages/lib/python3.7/site-packages/ray/core/src/ray/raylet/raylet_monitor
+      patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" ./_build/pip_packages/lib/python3.7/site-packages/ray/core/src/plasma/plasma_store_server
+    '';
+
+
+  pythonImportsCheck = [
+    "ray"
+  ];
+
+  meta = with stdenv.lib; {
+    description = "A system for parallel and distributed Python that unifies "
+                 "the ML ecosystem.";
+    homepage = https://ray.io;
+    license = licenses.asl20;
+    maintainers = with maintainers; [ mjlbach ];
+    platforms = [ "x86_64-linux" ];
+    # Python 2.7 build uses different string encoding.
+    # See https://github.com/NixOS/nixpkgs/pull/37044#issuecomment-373452253
+    broken = stdenv.isDarwin
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 08f9904e5483..b2a2413b8a16 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6714,6 +6714,8 @@ in {
 
   clize = callPackage ../development/python-modules/clize { };
 
+  ray = callPackage ../development/python-modules/ray { } ; 
+
   rl-coach = callPackage ../development/python-modules/rl-coach { };
 
   zerobin = callPackage ../development/python-modules/zerobin { };
