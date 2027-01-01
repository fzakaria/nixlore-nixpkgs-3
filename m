From: "Patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mago: 1.66.3 -> 1.74.1
Date: Fri, 01 Jan 2027 10:39:45 +0000
Message-ID: <610103.patch.7a606b2425d8@nixpkgs.nixlore.dev>
In-Reply-To: <610103@nixpkgs.nixlore.dev>
References: <610103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610103/commits/7a606b2425d893dd5294eaf006e0ec477967fe2a
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101103945.KSp_KTxrR2ZauUuJEsOVkF7IRBrS6JvNjyp4q_3D37E@z>

---
 pkgs/by-name/ma/mago/package.nix | 15 +++++----------
 1 file changed, 5 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ma/mago/package.nix b/pkgs/by-name/ma/mago/package.nix
index 1be0d238e01e..57cd2a32ebc9 100644
--- a/pkgs/by-name/ma/mago/package.nix
+++ b/pkgs/by-name/ma/mago/package.nix
@@ -3,33 +3,28 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  aws-lc,
   gitMinimal,
   installShellFiles,
   pkg-config,
-  openssl,
   zstd,
   versionCheckHook,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mago";
-  version = "1.66.3";
+  version = "1.74.1";
   __darwinAllowLocalNetworking = true;
 
   src = fetchFromGitHub {
     owner = "carthage-software";
     repo = "mago";
     tag = finalAttrs.version;
-    hash = "sha256-1CFCmTsQ6Uu4vfvj7Vqf+y/RijhKHL+sYPLXT38Bijk=";
+    hash = "sha256-vX4dsIqq9FlH76J84ouMiD9Hx2QTsYiSvuDdLSso/lw=";
     forceFetchGit = true; # Does not download all files otherwise
   };
 
-  cargoHash = "sha256-isOc5BWgzcQFcQwOOwVjswTvQYilbRG8NxIs3f89eX4=";
-
-  env = {
-    # Get openssl-sys to use pkg-config
-    OPENSSL_NO_VENDOR = 1;
-  };
+  cargoHash = "sha256-YL/QrXevsz02/0v2B8Mwdz7IeeVM3KZ8NicXeCQ5gZQ=";
 
   nativeBuildInputs = [
     installShellFiles
@@ -37,7 +32,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
-    openssl
+    aws-lc
     zstd
   ];
 
