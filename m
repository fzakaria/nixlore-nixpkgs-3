From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/18] python3Packages.diffusers: 0.42.1 -> 0.43.0
Date: Fri, 25 Dec 2026 17:39:09 +0000
Message-ID: <607317.patch.a8f10bbdd4ac@nixpkgs.nixlore.dev>
In-Reply-To: <607317@nixpkgs.nixlore.dev>
References: <607317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607317/commits/a8f10bbdd4ac3b2593f1f6164ee09e131d1990fd
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225173909.8RFwBtwdNY3dNLLTxf7KWRRwJRNbA2KAtr9VBtqCaVc@z>

Diff: https://github.com/huggingface/diffusers/compare/v0.42.1...v0.43.0

Changelog: https://github.com/huggingface/diffusers/releases/tag/v0.43.0

Assisted-by: OpenCode (mistral-5-flash)
---
 pkgs/development/python-modules/diffusers/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/diffusers/default.nix b/pkgs/development/python-modules/diffusers/default.nix
index 5a8a9a700ec9..1836e43db40e 100644
--- a/pkgs/development/python-modules/diffusers/default.nix
+++ b/pkgs/development/python-modules/diffusers/default.nix
@@ -23,6 +23,7 @@
   peft,
   protobuf,
   tensorboard,
+  timm,
   torch,
 
   # tests
@@ -42,14 +43,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "diffusers";
-  version = "0.42.1";
+  version = "0.43.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "huggingface";
     repo = "diffusers";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IVenXKmO+vOkYjkKnkHbm6LQ+4+ywqaCzzAAbdnmdyk=";
+    hash = "sha256-T2z00R1JEFa2y9f90DbXUqoCyh0YhqMHHuNNC2EX/oM=";
   };
 
   build-system = [ setuptools ];
@@ -77,6 +78,7 @@ buildPythonPackage (finalAttrs: {
       peft
       protobuf
       tensorboard
+      timm
     ];
   };
 
