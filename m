From: =?utf-8?q?V=C3=A4in=C3=B6_J=C3=A4rvel=C3=A4?= <vaino@jarve.la>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Use llvmPackages_7 explicitly for ccls
Date: Wed, 13 Mar 2019 10:20:32 +0000
Message-ID: <57565.patch.4c53321e9636@nixpkgs.nixlore.dev>
In-Reply-To: <57565@nixpkgs.nixlore.dev>
References: <57565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57565/commits/4c53321e9636217a7e521a812ddec0b8b0bc2207
X-GitHub-Login: Kaali
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

llvmPackages_latest picks too old LLVM for ccls on macOS. Which breaks
the build.
---
 pkgs/top-level/all-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fb50ca7532d5..0a4c5ceec152 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8589,8 +8589,8 @@ in
   };
 
   ccls = callPackage ../development/tools/misc/ccls {
-    llvmPackages = llvmPackages_latest;
-    stdenv = llvmPackages_latest.stdenv;
+    llvmPackages = llvmPackages_7;
+    stdenv = llvmPackages_7.stdenv;
   };
 
   credstash = with python3Packages; toPythonApplication credstash;
