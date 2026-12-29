From: "nicknb" <nicknb@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.uv-build: 0.13.9 -> 0.14.0
Date: Tue, 29 Dec 2026 12:14:24 +0000
Message-ID: <608905.patch.9a8d9c582737@nixpkgs.nixlore.dev>
In-Reply-To: <608905@nixpkgs.nixlore.dev>
References: <608905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608905/commits/9a8d9c5827373181f53476d91d8ed69be136996c
X-GitHub-Login: fk29g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229121424.Ex1Mlr5VX-pCdOaGpfejiMfY1ZNd5T0PTKwmVvmmdNs@z>

Changelog: https://github.com/astral-sh/uv/blob/0.14.0/CHANGELOG.md
---
 pkgs/development/python-modules/uv-build/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/uv-build/default.nix b/pkgs/development/python-modules/uv-build/default.nix
index f0faa64a96c4..1ae15f559436 100644
--- a/pkgs/development/python-modules/uv-build/default.nix
+++ b/pkgs/development/python-modules/uv-build/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "uv-build";
-  version = "0.13.9";
+  version = "0.14.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "astral-sh";
     repo = "uv";
     tag = finalAttrs.version;
-    hash = "sha256-D+NUKgwVCfsc8t4egZ7Tq8pjqHm0vYlJbqnH7D1I0ZU=";
+    hash = "sha256-P+BcCF7pDaXNIawZPcE2986TWFlI323bC2CHRq8uiaY=";
   };
 
   # Add the missing FIEMAP ioctl constants for loongarch64
@@ -45,7 +45,7 @@ buildPythonPackage (finalAttrs: {
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-nmUByTBYI4dzj+ohszZ3x8jOb5yacMInAPnP5Fn2zOA=";
+    hash = "sha256-Ry4hIAvsCINTrHu0llbGjCGAH3cjcjdgZdsACH9bszw=";
   };
 
   buildAndTestSubdir = "crates/uv-build";
