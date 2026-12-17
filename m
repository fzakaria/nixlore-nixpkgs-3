From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zxing-cpp: add gst-plugins-bad and prison to passthru.tests
Date: Thu, 17 Dec 2026 19:38:26 +0000
Message-ID: <603900.patch.e7fb1d8cb6f6@nixpkgs.nixlore.dev>
In-Reply-To: <603900@nixpkgs.nixlore.dev>
References: <603900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603900/commits/e7fb1d8cb6f607c27d1e616d119c543e031f7461
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6.3-Astra)
---
 pkgs/by-name/zx/zxing-cpp/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/zx/zxing-cpp/package.nix b/pkgs/by-name/zx/zxing-cpp/package.nix
index 8a6b3e6b0a3e..a0b79c9c8056 100644
--- a/pkgs/by-name/zx/zxing-cpp/package.nix
+++ b/pkgs/by-name/zx/zxing-cpp/package.nix
@@ -3,11 +3,15 @@
   cmake,
   fetchFromGitHub,
   gitUpdater,
-  python3,
   stdenv,
   libzint,
   pkg-config,
   stb,
+
+  # for passthru.tests
+  gst_all_1,
+  kdePackages,
+  python3,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -43,6 +47,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     tests = {
+      inherit (gst_all_1) gst-plugins-bad;
+      inherit (kdePackages) prison;
       inherit (python3.pkgs) zxing-cpp;
     };
     updateScript = gitUpdater {
