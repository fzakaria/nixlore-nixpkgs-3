From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libvirt: add pkgConfigModules and test
Date: Sun, 27 Dec 2026 10:52:30 +0000
Message-ID: <607994.patch.ddfe3cab441b@nixpkgs.nixlore.dev>
In-Reply-To: <607994@nixpkgs.nixlore.dev>
References: <607994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607994/commits/ddfe3cab441b03db0fdd91f4a0bd92038888ec05
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libvirt/package.nix | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libvirt/package.nix b/pkgs/by-name/li/libvirt/package.nix
index d6ee2325594b..7f0ca53cfb61 100644
--- a/pkgs/by-name/li/libvirt/package.nix
+++ b/pkgs/by-name/li/libvirt/package.nix
@@ -77,6 +77,9 @@
   # Runtime dependencies, Darwin
   qemu,
 
+  # Passthru tests
+  testers,
+
   # Options
   enableCeph ? false,
   enableGlusterfs ? false,
@@ -405,7 +408,12 @@ stdenv.mkDerivation (finalAttrs: {
     update-source-version perlPackages.SysVirt "$sysvirtVersion" --file="pkgs/top-level/perl-packages.nix"
   '';
 
-  passthru.tests.libvirtd = nixosTests.libvirtd;
+  passthru.tests = {
+    libvirtd = nixosTests.libvirtd;
+    pkg-config = testers.hasPkgConfigModules {
+      package = finalAttrs.finalPackage;
+    };
+  };
 
   __structuredAttrs = true;
 
@@ -420,5 +428,11 @@ stdenv.mkDerivation (finalAttrs: {
       lovesegfault
       phip1611
     ];
+    pkgConfigModules = [
+      "libvirt"
+      "libvirt-admin"
+      "libvirt-lxc"
+      "libvirt-qemu"
+    ];
   };
 })
