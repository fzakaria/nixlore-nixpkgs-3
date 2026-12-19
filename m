From: "Ryan Yin" <xiaoyin_c@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] openvino-genai: 2026.4.0.0 -> 2026.5.1.0
Date: Sat, 19 Dec 2026 09:47:50 +0000
Message-ID: <604585.patch.eb3c37f643aa@nixpkgs.nixlore.dev>
In-Reply-To: <604585@nixpkgs.nixlore.dev>
References: <604585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604585/commits/eb3c37f643aa86e2f565fc988211f505cb16aa6d
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/openvinotoolkit/openvino.genai/releases/tag/2026.5.1.0

Assisted-by: DeepSeek Harness (Muse-Glimmer-1.5-30B-Q4_K-vision, claude-fable-5-2)
---
 pkgs/by-name/op/openvino-genai/package.nix | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/op/openvino-genai/package.nix b/pkgs/by-name/op/openvino-genai/package.nix
index 7669ef155580..08d089059100 100644
--- a/pkgs/by-name/op/openvino-genai/package.nix
+++ b/pkgs/by-name/op/openvino-genai/package.nix
@@ -17,6 +17,9 @@
   python3Packages,
 }:
 
+# nixpkgs-update: no auto update
+# version needs to stay in sync with openvino
+
 let
   inherit (lib) cmakeBool cmakeFeature;
 
@@ -55,18 +58,16 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "openvino-genai";
-  version = "2026.4.0.0";
+  version = "2026.5.1.0";
 
   __structuredAttrs = true;
 
-  src =
-    assert lib.hasPrefix openvino.version finalAttrs.version;
-    fetchFromGitHub {
-      owner = "openvinotoolkit";
-      repo = "openvino.genai";
-      tag = finalAttrs.version;
-      hash = "sha256-sRJbnXF7/CaHx86+dbIDv9FC1GthMW58vstQ4elf16Q=";
-    };
+  src = fetchFromGitHub {
+    owner = "openvinotoolkit";
+    repo = "openvino.genai";
+    tag = finalAttrs.version;
+    hash = "sha256-OrACHMoE9Fos2S7tgvUaryNJxa9dlKSZLZhHr+XLo9Y=";
+  };
 
   outputs = [
     "out"
