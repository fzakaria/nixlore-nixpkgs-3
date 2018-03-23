From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systemd: patch to build on musl
Date: Fri, 23 Mar 2018 22:25:44 +0000
Message-ID: <37715.patch.13510d3dbe08@nixpkgs.nixlore.dev>
In-Reply-To: <37715@nixpkgs.nixlore.dev>
References: <37715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37715/commits/13510d3dbe08e5bfc5454faf3fe543991dbf6e29
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patches largely from OE which just updated to 237,
few needed rebasing but nothing major.
---
 pkgs/os-specific/linux/systemd/default.nix | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 0bb9f509b38a..d64a78b1d058 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -17,7 +17,7 @@ assert stdenv.isLinux;
 let
   pythonLxmlEnv = buildPackages.python3Packages.python.withPackages ( ps: with ps; [ python3Packages.lxml ]);
 
-in stdenv.mkDerivation rec {
+in stdenv.mkDerivation (rec {
   version = "238";
   name = "systemd-${version}";
 
@@ -88,6 +88,12 @@ in stdenv.mkDerivation rec {
     "-Dsulogin-path=${utillinux}/bin/sulogin"
     "-Dmount-path=${utillinux}/bin/mount"
     "-Dumount-path=${utillinux}/bin/umount"
+  ] ++ stdenv.lib.optionals stdenv.hostPlatform.isMusl [
+    "-Dnss-systemd=false"
+    "-Dlocaled=false"
+    "-Dresolve=false"
+    "-Dutmp=false"
+    "-Dmyhostname=false"
   ];
 
   preConfigure = ''
@@ -210,4 +216,13 @@ in stdenv.mkDerivation rec {
     platforms = stdenv.lib.platforms.linux;
     maintainers = [ stdenv.lib.maintainers.eelco ];
   };
-}
+} // stdenv.lib.optionalAttrs stdenv.hostPlatform.isMusl {
+  patches =
+    let systemd_rev = "c58ab03f64890e7db88745a843bd4520e307099b"; # v238-stable
+  in [
+    (fetchpatch {
+      url = "https://github.com/dtzWill/systemd/compare/${systemd_rev}...238-musl.patch";
+      sha256 = "09s5gbccbmm4j4p9fyn6x59achrlxk30rp5pmi20bh527mjgw442";
+    })
+  ];
+})
