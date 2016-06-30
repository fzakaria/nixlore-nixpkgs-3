From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] opencl-icd: refactor a bit
Date: Thu, 30 Jun 2016 15:22:13 +0000
Message-ID: <16623.patch.d107e2c44fc2@nixpkgs.nixlore.dev>
In-Reply-To: <16623@nixpkgs.nixlore.dev>
References: <16623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16623/commits/d107e2c44fc2da4156ac5521ea4bb46cd633a504
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add missing meta attributes
---
 .../libraries/opencl-icd/default.nix          | 20 +++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/libraries/opencl-icd/default.nix b/pkgs/development/libraries/opencl-icd/default.nix
index 9f556739ae62..1b8f62b18a3c 100644
--- a/pkgs/development/libraries/opencl-icd/default.nix
+++ b/pkgs/development/libraries/opencl-icd/default.nix
@@ -1,15 +1,23 @@
-{ stdenv, fetchurl, ruby, opencl-headers }: let
+{ stdenv, fetchurl, ruby, opencl-headers }:
 
+stdenv.mkDerivation rec {
+  name = "opencl-icd-${version}";
   version = "2.2.9";
 
-in stdenv.mkDerivation {
-
-  name = "opencl-icd-${version}";
-  buildInputs = [ ruby opencl-headers ];
-  configureFlags = [ "--enable-official-khronos-headers" ];
   src = fetchurl {
     url = "https://forge.imag.fr/frs/download.php/716/ocl-icd-${version}.tar.gz";
     sha256 = "1rgaixwnxmrq2aq4kcdvs0yx7i6krakarya9vqs7qwsv5hzc32hc";
   };
 
+  buildInputs = [ ruby opencl-headers ];
+
+  configureFlags = [ "--enable-official-khronos-headers" ];
+
+  meta = with stdenv.lib; {
+    description = "This free ICD Loader can load any (free or non free) ICD";
+    homepage = https://forge.imag.fr/projects/ocl-icd/;
+    license = licenses.bsd2;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ zimbatm ];
+  };
 }
