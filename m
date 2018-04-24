From: "Emanuel Evans" <mail@emanuel.industries>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minikube: Add the kvm2 driver
Date: Tue, 24 Apr 2018 21:24:58 +0000
Message-ID: <39438.patch.c24a7f1ada67@nixpkgs.nixlore.dev>
In-Reply-To: <39438@nixpkgs.nixlore.dev>
References: <39438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39438/commits/c24a7f1ada6759392bfe6fa84c049c8c1f5bc5b5
X-GitHub-Login: shosti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The docker-machine-kvm driver is considered deprecated should be replaced with
the docker-machine-kvm2 driver (which is maintained by the minikube team).

See #34448
---
 .../networking/cluster/minikube/default.nix   | 36 +++++++++++++------
 1 file changed, 26 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/networking/cluster/minikube/default.nix b/pkgs/applications/networking/cluster/minikube/default.nix
index 53b24552d373..a28a3e8f7837 100644
--- a/pkgs/applications/networking/cluster/minikube/default.nix
+++ b/pkgs/applications/networking/cluster/minikube/default.nix
@@ -1,9 +1,31 @@
-{ stdenv, buildGoPackage, fetchFromGitHub, fetchurl, go-bindata, kubernetes, libvirt, qemu, docker-machine-kvm,
+{ stdenv, buildGoPackage, fetchFromGitHub, fetchurl, go-bindata, kubernetes, libvirt, pkgconfig, qemu, docker-machine-kvm,
   gpgme, makeWrapper, hostPlatform, vmnet }:
 
 let
+  version = "0.26.0";
+  src = fetchFromGitHub {
+    owner  = "kubernetes";
+    repo   = "minikube";
+    rev    = "v${version}";
+    sha256 = "1wc2gvmgb59yh0ldm2plvh6s8mvxvysrxp6w75z16ii86jmi3wr6";
+  };
+
+  docker-machine-kvm2 = buildGoPackage rec {
+    pname = "docker-machine-kvm2";
+    name = "${pname}-${version}";
+    inherit src;
+    inherit version;
+
+    buildInputs = [ pkgconfig ];
+    propagatedBuildInputs = [ libvirt ];
+
+    goPackagePath = "k8s.io/minikube";
+    subPackages = [ "cmd/drivers/kvm" ];
+    postInstall = "mv $bin/bin/kvm $bin/bin/docker-machine-driver-kvm2";
+  };
+
   binPath = [ kubernetes ]
-    ++ stdenv.lib.optionals stdenv.isLinux [ libvirt qemu docker-machine-kvm ]
+    ++ stdenv.lib.optionals stdenv.isLinux [ libvirt qemu docker-machine-kvm docker-machine-kvm2 ]
     ++ stdenv.lib.optionals stdenv.isDarwin [];
 
   # Normally, minikube bundles localkube in its own binary via go-bindata. Unfortunately, it needs to make that localkube
@@ -23,17 +45,11 @@ let
 in buildGoPackage rec {
   pname   = "minikube";
   name    = "${pname}-${version}";
-  version = "0.26.0";
+  inherit src;
+  inherit version;
 
   goPackagePath = "k8s.io/minikube";
 
-  src = fetchFromGitHub {
-    owner  = "kubernetes";
-    repo   = "minikube";
-    rev    = "v${version}";
-    sha256 = "1wc2gvmgb59yh0ldm2plvh6s8mvxvysrxp6w75z16ii86jmi3wr6";
-  };
-
   patches = [
     ./localkube.patch
   ];
