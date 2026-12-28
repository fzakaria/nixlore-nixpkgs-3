From: "c2fc2f" <contact@c2fc2f.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inkscape-extensions.textext: skip Python metadata check
Date: Mon, 28 Dec 2026 23:59:25 +0000
Message-ID: <608737.patch.d99bd9744035@nixpkgs.nixlore.dev>
In-Reply-To: <608737@nixpkgs.nixlore.dev>
References: <608737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608737/commits/d99bd9744035eeb92e037325713de94ad5198a0b
X-GitHub-Login: c2fc2f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

setup.py is a custom installer that never calls setup(), so no package
metadata is installed and pythonMetadataCheckPhase fails.

Drop the now unused dontUseSetuptoolsBuild.
---
 .../graphics/inkscape/extensions/textext/default.nix         | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/applications/graphics/inkscape/extensions/textext/default.nix b/pkgs/applications/graphics/inkscape/extensions/textext/default.nix
index 2e2fd2abe665..fc6aeade3d62 100644
--- a/pkgs/applications/graphics/inkscape/extensions/textext/default.nix
+++ b/pkgs/applications/graphics/inkscape/extensions/textext/default.nix
@@ -22,7 +22,7 @@ in
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "textext";
   version = "1.13.0";
-  format = "setuptools";
+  pyproject = false;
 
   src = fetchFromGitHub {
     owner = "textext";
@@ -66,9 +66,6 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   # https://github.com/NixOS/nixpkgs/issues/56943
   strictDeps = false;
 
-  # TexText doesn’t have a 'bdist_wheel' target.
-  dontUseSetuptoolsBuild = true;
-
   # TexText doesn’t have a 'test' target.
   doCheck = false;
 
