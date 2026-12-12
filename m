From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] python3Packages.awscrt: depends on libcrypto
Date: Sat, 12 Dec 2026 15:19:55 +0000
Message-ID: <601400.patch.9dedbba16bce@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/9dedbba16bcef5d26cb42d8794e291b69049ee77
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151955.1zwZBnGwUFm2HN9XsuoG8U0_4M5ofHD_2gq2ZQi--jI@z>

Without openssl or aws-lc the build fails with

    /nix/store/zmgigwj6svrmkhjf5xz91ggrz2dc5f34-binutils-2.46.1/bin/ld.bfd: cannot find -lcrypto: No such file or directory
---
 pkgs/development/python-modules/awscrt/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/awscrt/default.nix b/pkgs/development/python-modules/awscrt/default.nix
index c7fa3e5abce6..2f67adbb6f9a 100644
--- a/pkgs/development/python-modules/awscrt/default.nix
+++ b/pkgs/development/python-modules/awscrt/default.nix
@@ -13,6 +13,7 @@
   aws-c-mqtt,
   aws-c-s3,
   aws-checksums,
+  aws-lc,
   s2n-tls,
 }:
 
@@ -26,6 +27,11 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-Dc6/qnDPB5EzzSNSEZ49Bem4yh0WIXNs+1TAPz1f7w8=";
   };
 
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail "libname='crypto'" "libname='crypto-awslc'"
+  '';
+
   build-system = [ setuptools ];
 
   buildInputs = [
@@ -39,6 +45,7 @@ buildPythonPackage (finalAttrs: {
     aws-c-mqtt
     aws-c-s3
     aws-checksums
+    aws-lc
     s2n-tls
   ];
 
