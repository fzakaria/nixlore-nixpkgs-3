From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/53] onnx: 1.23.2 -> 1.24.0
Date: Thu, 19 Nov 2026 16:44:50 +0000
Message-ID: <590520.patch.c619e2d34bcc@nixpkgs.nixlore.dev>
In-Reply-To: <590520@nixpkgs.nixlore.dev>
References: <590520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590520/commits/c619e2d34bcc6497f5749a73e12d7f6aadf93f41
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/onnx/onnx/compare/v1.23.2...v1.24.0

Changelog: https://github.com/onnx/onnx/releases/tag/v1.24.0
---
 pkgs/by-name/on/onnx/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/on/onnx/package.nix b/pkgs/by-name/on/onnx/package.nix
index 1c4cf732b9b5..155fab031c95 100644
--- a/pkgs/by-name/on/onnx/package.nix
+++ b/pkgs/by-name/on/onnx/package.nix
@@ -32,18 +32,20 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
 
   pname = "onnx";
-  version = "1.23.2";
+  version = "1.24.0";
 
   src = fetchFromGitHub {
     owner = "onnx";
     repo = "onnx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5o8WhE8nQbDWN2gDs+HF1wrXbMqYg5/h0FrF5y1cils=";
+    hash = "sha256-37Obka3+81H5XpEaYEE2VW3FbUt0bCoVmC34NmQ04dw=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "protobuf==6.31.1" "protobuf"
+      --replace-fail \
+        "protobuf==6.31.1" \
+        "protobuf"
   '';
 
   outputs = [
