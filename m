From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] selinux-refpolicy: 2.20250923 -> 2.20260922
Date: Thu, 24 Dec 2026 02:22:43 +0000
Message-ID: <606748.patch.9cedd5507666@nixpkgs.nixlore.dev>
In-Reply-To: <606748@nixpkgs.nixlore.dev>
References: <606748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606748/commits/9cedd5507666babc93c6875d16b72c61375b53c6
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224022243.bDy6ck9NOrtL7m0YV99KHEHBNEHCVanE3K-7tWNTxGU@z>

---
 pkgs/by-name/se/selinux-refpolicy/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/selinux-refpolicy/package.nix b/pkgs/by-name/se/selinux-refpolicy/package.nix
index e57d9a84d808..c30795f5f28a 100644
--- a/pkgs/by-name/se/selinux-refpolicy/package.nix
+++ b/pkgs/by-name/se/selinux-refpolicy/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  bash,
   gnum4,
   python3,
   getopt,
@@ -13,13 +14,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "selinux-refpolicy";
-  version = "2.20250923";
+  version = "2.20260922";
 
   src = fetchFromGitHub {
     owner = "SELinuxProject";
     repo = "refpolicy";
     tag = "RELEASE_${lib.versions.major finalAttrs.version}_${lib.versions.minor finalAttrs.version}";
-    hash = "sha256-A7bC/44Swt1pe9qAubrOIVEJpsXeCkJUaftLHqq3EmM=";
+    hash = "sha256-7CrUqQnaXEBlY092ftcbcN/KVhxN4wWKnM2HPyyPaoc=";
   };
 
   nativeBuildInputs = [
@@ -28,6 +29,10 @@ stdenv.mkDerivation (finalAttrs: {
     getopt
   ];
 
+  postPatch = ''
+    substituteInPlace Makefile --replace-fail /bin/bash ${lib.getExe bash}
+  '';
+
   configurePhase = ''
     runHook preConfigure
     make conf ''${makeFlags[@]}
