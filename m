From: "Nick Spinale" <nick@nickspinale.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openvswitch: fix cross-compilation
Date: Mon, 16 Sep 2019 12:50:37 +0000
Message-ID: <68895.patch.3d84b6f5ea83@nixpkgs.nixlore.dev>
In-Reply-To: <68895@nixpkgs.nixlore.dev>
References: <68895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68895/commits/3d84b6f5ea83a235fe391aebdbe6e33163e13a4e
X-GitHub-Login: nspin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/openvswitch/default.nix | 5 ++---
 pkgs/top-level/all-packages.nix                | 2 +-
 2 files changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/openvswitch/default.nix b/pkgs/os-specific/linux/openvswitch/default.nix
index bf26b9e2b28b..730a93d0a333 100644
--- a/pkgs/os-specific/linux/openvswitch/default.nix
+++ b/pkgs/os-specific/linux/openvswitch/default.nix
@@ -17,9 +17,8 @@ in stdenv.mkDerivation rec {
 
   kernel = optional (_kernel != null) _kernel.dev;
 
-  nativeBuildInputs = [ pkgconfig ];
-  buildInputs = [ makeWrapper utillinux openssl libcap_ng python27
-                  perl procps which ];
+  nativeBuildInputs = [ pkgconfig openssl python27 perl which ];
+  buildInputs = [ makeWrapper utillinux openssl libcap_ng python27 procps ];
 
   configureFlags = [
     "--localstatedir=/var"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 21f5f14a2dcb..312bc9a85e34 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5298,7 +5298,7 @@ in
   opentracing-cpp = callPackage ../development/libraries/opentracing-cpp { };
 
   openvswitch = callPackage ../os-specific/linux/openvswitch {
-    openssl = openssl_1_0_2;
+    openssl = __splicedPackages.openssl_1_0_2;
   };
 
   optipng = callPackage ../tools/graphics/optipng {
