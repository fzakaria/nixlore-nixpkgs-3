From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] tcl: enable threads and 64-bit support
Date: Thu, 27 Dec 2018 17:14:12 +0000
Message-ID: <52983.patch.42070c9b0d9e@nixpkgs.nixlore.dev>
In-Reply-To: <52983@nixpkgs.nixlore.dev>
References: <52983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52983/commits/42070c9b0d9e700b0eaf2c49e52955af88155b17
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

64-bit support is only enabled on 64-bit systems
---
 pkgs/development/interpreters/tcl/generic.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/tcl/generic.nix b/pkgs/development/interpreters/tcl/generic.nix
index e1925821e5af..011b3a125ef2 100644
--- a/pkgs/development/interpreters/tcl/generic.nix
+++ b/pkgs/development/interpreters/tcl/generic.nix
@@ -19,13 +19,14 @@ stdenv.mkDerivation rec {
   '';
 
   configureFlags = [
+    "--enable-threads"
     # Note: using $out instead of $man to prevent a runtime dependency on $man.
     "--mandir=${placeholder "out"}/share/man"
     "--enable-man-symlinks"
     # Don't install tzdata because NixOS already has a more up-to-date copy.
     "--with-tzdata=no"
     "tcl_cv_strtod_unbroken=ok"
-  ];
+  ] ++ stdenv.lib.optional stdenv.is64bit "--enable-64bit";
 
   enableParallelBuilding = true;
 
