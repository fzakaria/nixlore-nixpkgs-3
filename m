From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.transformer-engine: 2.21.0 -> 2.22.0
Date: Sat, 19 Dec 2026 17:00:25 +0000
Message-ID: <604728.patch.c11eef817207@nixpkgs.nixlore.dev>
In-Reply-To: <604728@nixpkgs.nixlore.dev>
References: <604728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604728/commits/c11eef8172075c85e3802a544a725323d7d594e7
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/NVIDIA/TransformerEngine/compare/v2.21.0...v2.22.0

Changelog: https://github.com/NVIDIA/TransformerEngine/releases/tag/v2.22.0
---
 .../development/python-modules/transformer-engine/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/transformer-engine/default.nix b/pkgs/development/python-modules/transformer-engine/default.nix
index 2220943f2774..3d5059878bb7 100644
--- a/pkgs/development/python-modules/transformer-engine/default.nix
+++ b/pkgs/development/python-modules/transformer-engine/default.nix
@@ -99,7 +99,7 @@ let
 in
 buildPythonPackage.override { stdenv = backendStdenv; } (finalAttrs: {
   pname = "transformer-engine";
-  version = "2.21.0";
+  version = "2.22.0";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -108,7 +108,7 @@ buildPythonPackage.override { stdenv = backendStdenv; } (finalAttrs: {
     tag = "v${finalAttrs.version}";
     # Their CMakeLists.txt does not easily let us inject dependencies
     fetchSubmodules = true;
-    hash = "sha256-vncBah8PBZGxnVI5XcWTHFZiHQHaQ1Sjo1ZI+9di4kk=";
+    hash = "sha256-bevqzm7abqIV0PNVhSnlGF84m4ZKLonxoHx1ZxgOdPg=";
   };
 
   patches = optionals cudaSupport [
