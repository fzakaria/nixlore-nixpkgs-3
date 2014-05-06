From: "Vladimir Kirillov" <proger@wilab.org.ua>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sysdig: update to 0.1.81
Date: Tue, 06 May 2014 20:55:42 +0000
Message-ID: <2548.patch.bf9612e797a9@nixpkgs.nixlore.dev>
In-Reply-To: <2548@nixpkgs.nixlore.dev>
References: <2548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2548/commits/bf9612e797a9da1610b3c6bb7b68d1eed82fdbc4
X-GitHub-Login: proger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/sysdig/default.nix | 25 +++++++++++------------
 1 file changed, 12 insertions(+), 13 deletions(-)

diff --git a/pkgs/os-specific/linux/sysdig/default.nix b/pkgs/os-specific/linux/sysdig/default.nix
index 6f5bb3869bb2..69bb5e43a546 100644
--- a/pkgs/os-specific/linux/sysdig/default.nix
+++ b/pkgs/os-specific/linux/sysdig/default.nix
@@ -1,16 +1,14 @@
-{stdenv, fetchurl, cmake, luajit, kernel}:
+{stdenv, fetchurl, cmake, luajit, kernel, zlib}:
 let
-  s = # Generated upstream information
-  rec {
+  s = rec {
     baseName="sysdig";
-    version="0.1.79";
+    version="0.1.81";
     name="${baseName}-${version}";
-    hash="04ng4q859xxlpsnavx6rcgmq7frzgbzxm0p5zmdsmhz8m6hfvz7l";
-    url="https://github.com/draios/sysdig/archive/0.1.79.tar.gz";
-    sha256="04ng4q859xxlpsnavx6rcgmq7frzgbzxm0p5zmdsmhz8m6hfvz7l";
+    url="https://github.com/draios/sysdig/archive/${version}.tar.gz";
+    sha256="0p9j1fy7lr027nsvr5bq0416nlsbvk02irzazmigsbr03fg0x1wv";
   };
   buildInputs = [
-    cmake luajit kernel
+    cmake luajit kernel zlib
   ];
 in
 stdenv.mkDerivation {
@@ -22,13 +20,14 @@ stdenv.mkDerivation {
 
   cmakeFlags = [
     "-DUSE_BUNDLED_LUAJIT=OFF"
+    "-DUSE_BUNDLED_ZLIB=OFF"
   ];
-  makeFlags = [
-    "KERNELDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
-  ];
+  preConfigure = ''
+    export INSTALL_MOD_PATH="$out"
+    export KERNELDIR="${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+  '';
   postInstall = ''
-    mkdir -p $out/lib/modules/${kernel.modDirVersion}/misc/sysdig
-    cp driver/*.ko $out/lib/modules/${kernel.modDirVersion}/misc/sysdig
+    make install_driver
   '';
 
   meta = {
