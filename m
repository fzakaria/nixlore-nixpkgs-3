From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vllm: 0.35.0 -> 0.36.0
Date: Sun, 27 Dec 2026 23:57:39 +0000
Message-ID: <608277.patch.6cde93f3982a@nixpkgs.nixlore.dev>
In-Reply-To: <608277@nixpkgs.nixlore.dev>
References: <608277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608277/commits/6cde93f3982ac9bab9c798984ac1ac77c0e5f6c0
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/vllm-project/vllm/compare/v0.35.0...v0.36.0

Changelog: https://github.com/vllm-project/vllm/releases/tag/v0.36.0
---
 pkgs/development/python-modules/vllm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
index 923be70d603c..93a3873bec92 100644
--- a/pkgs/development/python-modules/vllm/default.nix
+++ b/pkgs/development/python-modules/vllm/default.nix
@@ -463,14 +463,14 @@ in
 
 buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
   pname = "vllm";
-  version = "0.35.0";
+  version = "0.36.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "vllm-project";
     repo = "vllm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VtjfmB451lefQE1ujpRIjBaFFwFDhjGMXGva6jF6US0=";
+    hash = "sha256-bEnujlCd2zo7pWM+cDkr5QJxYsIH4Z8zEdTtTn9XcyE=";
   };
 
   cargoRoot = "rust";
@@ -481,7 +481,7 @@ buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
       src
       cargoRoot
       ;
-    hash = "sha256-1jOWcegpPbyxfx9gpaK92zAITIAd9NHPAj25p5BmUf4=";
+    hash = "sha256-thUvjPgKzfw4i3YgDEdzAJm4s6aOtxwpCu3lm0OKj7M=";
   };
 
   patches = [
