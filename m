From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ccls: Use latest llvmPackages if possible
Date: Thu, 14 May 2020 22:12:43 +0000
Message-ID: <87848.patch.9b58388290aa@nixpkgs.nixlore.dev>
In-Reply-To: <87848@nixpkgs.nixlore.dev>
References: <87848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87848/commits/9b58388290aad4a62277f6e689bfa0a4de97102b
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Darwin, according to ofborg the build fails but Linux should still
use the latest version if possible, see:
https://discourse.nixos.org/t/nixpkgs-policy-regarding-libraries-available-in-multiple-versions/7026
---
 pkgs/top-level/all-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 039c1f78af9f..0b7b481718a6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10266,8 +10266,8 @@ in
 
 
   ccls = callPackage ../development/tools/misc/ccls {
-    llvmPackages = llvmPackages_8;
-    stdenv = llvmPackages_8.stdenv;
+    # From some reason the build fails for darwin if it uses llvm 10
+    llvmPackages = if stdenv.isDarwin then llvmPackages_latest else llvmPackages_9;
   };
 
   credstash = with python3Packages; toPythonApplication credstash;
