From: "Mikael Brockman" <mikael@brockman.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/18] libselinux: fix Python binding
Date: Thu, 11 Aug 2016 19:32:58 +0000
Message-ID: <17670.patch.58544b33b6ce@nixpkgs.nixlore.dev>
In-Reply-To: <17670@nixpkgs.nixlore.dev>
References: <17670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17670/commits/58544b33b6ce19066f3c9320b52ee39b231cad27
X-GitHub-Login: dbrock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applies unreleased patch from upstream.
---
 pkgs/os-specific/linux/libselinux/default.nix | 20 +++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/pkgs/os-specific/linux/libselinux/default.nix b/pkgs/os-specific/linux/libselinux/default.nix
index bd01291e2419..be192abba21a 100644
--- a/pkgs/os-specific/linux/libselinux/default.nix
+++ b/pkgs/os-specific/linux/libselinux/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, pkgconfig, libsepol, pcre
+{ stdenv, fetchurl, fetchpatch, pkgconfig, libsepol, pcre
 , enablePython ? true, swig ? null, python ? null
 }:
 
@@ -21,15 +21,19 @@ stdenv.mkDerivation rec {
 
   NIX_CFLAGS_COMPILE = "-fstack-protector-all -std=gnu89";
 
+  patches = [
+    # Fix Python package issue arising from recent SWIG changes.
+    (fetchpatch {
+      url = "https://github.com/SELinuxProject/selinux/commit/a9604c30a5e2f71007d31aa6ba41cf7b95d94822.patch";
+      sha256 = "030qaq1f78yvnr5wzwaxsn0jak89y7nmh93yxdssb4418si7chv4";
+      addPrefixes = true;
+    })
+  ];
+
+  patchFlags = ["-p2"];
+  
   postPatch = optionalString enablePython ''
     sed -i -e 's|\$(LIBDIR)/libsepol.a|${libsepol}/lib/libsepol.a|' src/Makefile
-
-    # Workaround for a change in Python import stuff in SWIG 3.0.8.
-    # This has been fixed in SELinux upstream (commit a9604c30) but
-    # it's not released.
-    substituteInPlace src/Makefile --replace \
-      site-packages/selinux/_selinux.so \
-      site-packages/_selinux.so
   '';
 
   preBuild = ''
