From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zxing-cpp: add gst-plugins-bad and prison to passthru.tests
Date: Thu, 17 Dec 2026 19:38:26 +0000
Message-ID: <603900.patch.84505008e39a@nixpkgs.nixlore.dev>
In-Reply-To: <603900@nixpkgs.nixlore.dev>
References: <603900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603900/commits/84505008e39aed9fee9c8321c7c331ceb2cf3e5d
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6.3-Astra)
---
 pkgs/by-name/zx/zxing-cpp/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/zx/zxing-cpp/package.nix b/pkgs/by-name/zx/zxing-cpp/package.nix
index c09c5cae3115..03fe6e78cf09 100644
--- a/pkgs/by-name/zx/zxing-cpp/package.nix
+++ b/pkgs/by-name/zx/zxing-cpp/package.nix
@@ -3,11 +3,15 @@
   cmake,
   fetchFromGitHub,
   nix-update-script,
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
   testers,
 }:
 
@@ -56,6 +60,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     tests = {
+      inherit (gst_all_1) gst-plugins-bad;
+      inherit (kdePackages) prison;
       inherit (python3.pkgs) zxing-cpp;
       pkg-config = testers.hasPkgConfigModules {
         package = finalAttrs.finalPackage;
