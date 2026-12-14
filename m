From: "jaredmontoya" <49511278+jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.onnx-asr: 0.12.0 -> 0.13.0
Date: Mon, 14 Dec 2026 13:33:00 +0000
Message-ID: <602323.patch.6b28a7e91727@nixpkgs.nixlore.dev>
In-Reply-To: <602323@nixpkgs.nixlore.dev>
References: <602323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602323/commits/6b28a7e9172743f23db178ead8830a2a6037e05e
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/istupakov/onnx-asr/compare/v0.12.0...v0.13.0
---
 pkgs/development/python-modules/onnx-asr/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/onnx-asr/default.nix b/pkgs/development/python-modules/onnx-asr/default.nix
index ea3f8bdf6dac..011fc215eb1a 100644
--- a/pkgs/development/python-modules/onnx-asr/default.nix
+++ b/pkgs/development/python-modules/onnx-asr/default.nix
@@ -10,7 +10,6 @@
 
   # build-time deps for the custom hatch build hook that generates
   # ONNX preprocessor models (listed in pyproject.toml [dependency-groups] build)
-  ml-dtypes,
   numpy,
   onnxscript,
 
@@ -23,20 +22,19 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "onnx-asr";
-  version = "0.12.0";
+  version = "0.13.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "istupakov";
     repo = "onnx-asr";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PUlGF8ICXWwSpeWufduJL7wLsIcI+bmoHrj9ZHrgX3U=";
+    hash = "sha256-pu8u+MuuPaHZQDX/0mEe6rbNa7Tg6s+2RsYRi0UjmUs=";
   };
 
   build-system = [
     hatch-vcs
     hatchling
-    ml-dtypes
     numpy
     onnxscript
   ];
