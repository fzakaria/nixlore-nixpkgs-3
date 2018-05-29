From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.bcc-python: init at 0.5
Date: Tue, 29 May 2018 07:39:52 +0000
Message-ID: <41196.patch.e1d1d4ad9b6b@nixpkgs.nixlore.dev>
In-Reply-To: <41196@nixpkgs.nixlore.dev>
References: <41196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41196/commits/e1d1d4ad9b6b917bbab0ab5e89068c46fb4f786c
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add bcc python bindings (https://github.com/iovisor/bcc), aka tools to
play with BPF and kernel.
---
 pkgs/os-specific/linux/bcc/default.nix | 19 +++++++++++++++++--
 pkgs/top-level/python-packages.nix     |  2 ++
 2 files changed, 19 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/bcc/default.nix b/pkgs/os-specific/linux/bcc/default.nix
index 2e2c872fb187..a8facba46fc8 100644
--- a/pkgs/os-specific/linux/bcc/default.nix
+++ b/pkgs/os-specific/linux/bcc/default.nix
@@ -1,8 +1,11 @@
 { stdenv, fetchFromGitHub, fetchpatch, makeWrapper, cmake, llvmPackages, kernel
 , flex, bison, elfutils, python, pythonPackages, luajit, netperf, iperf, libelf
 , systemtap
+, pythonSupport ? true
 }:
 
+with stdenv;
+
 stdenv.mkDerivation rec {
   version = "0.5.0";
   name = "bcc-${version}";
@@ -14,6 +17,8 @@ stdenv.mkDerivation rec {
     sha256 = "0bb3244xll5sqx0lvrchg71qy2zg0yj6r5h4v5fvrg1fjhaldys9";
   };
 
+  outputs = [ "out" ] ++ lib.optional pythonSupport "py";
+
   buildInputs = [
     llvmPackages.llvm llvmPackages.clang-unwrapped kernel
     elfutils python pythonPackages.netaddr luajit netperf iperf
@@ -28,6 +33,11 @@ stdenv.mkDerivation rec {
     })
   ];
 
+  postPatch = lib.optionalString pythonSupport ''
+    substituteInPlace src/python/bcc/libbcc.py --replace \
+      "libbcc.so.0" "$out/lib/libbcc.so.0"
+  '';
+
   nativeBuildInputs = [ makeWrapper cmake flex bison ]
     # libelf is incompatible with elfutils-libelf
     ++ stdenv.lib.filter (x: x != libelf) kernel.moduleBuildDependencies;
@@ -37,6 +47,7 @@ stdenv.mkDerivation rec {
       "-DREVISION=${version}"
       "-DENABLE_USDT=ON"
       "-DENABLE_CPP_API=ON"
+      "-DPYTHON_CMD=${python.interpreter}"
     ];
 
   postInstall = ''
@@ -47,13 +58,17 @@ stdenv.mkDerivation rec {
 
     find $out/share/bcc/tools -type f -executable -print0 | \
     while IFS= read -r -d ''$'\0' f; do
-      pythonLibs="$out/lib/python2.7/site-packages:${pythonPackages.netaddr}/lib/${python.libPrefix}/site-packages"
+      pythonLibs="${if pythonSupport then "$py" else "$out"}/lib/python2.7/site-packages:${pythonPackages.netaddr}/lib/${python.libPrefix}/site-packages"
       rm -f $out/bin/$(basename $f)
       makeWrapper $f $out/bin/$(basename $f) \
         --prefix LD_LIBRARY_PATH : $out/lib \
         --prefix PYTHONPATH : "$pythonLibs"
     done
-  '';
+  ''
+  + lib.optionalString pythonSupport ''
+    moveToOutput lib/python2.7 "$py"
+  ''
+  ;
 
   meta = with stdenv.lib; {
     description = "Dynamic Tracing Tools for Linux";
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 739c40b2d630..adfd4c5c9864 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -211,6 +211,8 @@ in {
 
   bayespy = callPackage ../development/python-modules/bayespy { };
 
+  bcc-python = (toPythonModule (pkgs.linuxPackages.bcc.override{pythonSupport=true; inherit python;})).py;
+
   bitcoinlib = callPackage ../development/python-modules/bitcoinlib { };
 
   bitcoin-price-api = callPackage ../development/python-modules/bitcoin-price-api { };
