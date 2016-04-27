From: "John Ericson" <jericson@galois.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] Move up `inherit` binding for consistency
Date: Wed, 27 Apr 2016 20:07:20 +0000
Message-ID: <15043.patch.2df990967be3@nixpkgs.nixlore.dev>
In-Reply-To: <15043@nixpkgs.nixlore.dev>
References: <15043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15043/commits/2df990967be3c21f074c56682f8fa47bdd7cba7b
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/cross/default.nix  | 2 +-
 pkgs/stdenv/custom/default.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/stdenv/cross/default.nix b/pkgs/stdenv/cross/default.nix
index 4b7d81879b1f..e48124f1c4db 100644
--- a/pkgs/stdenv/cross/default.nix
+++ b/pkgs/stdenv/cross/default.nix
@@ -17,10 +17,10 @@ rec {
   # be used to build compilers and other such tools targeting the cross
   # platform. Then, `forceNativeDrv` can be removed.
   buildPackages = allPackages {
+    inherit system platform crossSystem config;
     # It's OK to change the built-time dependencies
     allowCustomOverrides = true;
     bootStdenv = vanillaStdenv;
-    inherit system platform crossSystem config;
   };
 
   stdenvCross = buildPackages.makeStdenvCross
diff --git a/pkgs/stdenv/custom/default.nix b/pkgs/stdenv/custom/default.nix
index 6d2aa8c59b3f..4c14d6411f10 100644
--- a/pkgs/stdenv/custom/default.nix
+++ b/pkgs/stdenv/custom/default.nix
@@ -7,10 +7,10 @@ rec {
   });
 
   buildPackages = allPackages {
+    inherit system platform crossSystem config;
     # It's OK to change the built-time dependencies
     allowCustomOverrides = true;
     bootStdenv = vanillaStdenv;
-    inherit system platform crossSystem config;
   };
 
   stdenvCustom = config.replaceStdenv { pkgs = buildPackages; };
