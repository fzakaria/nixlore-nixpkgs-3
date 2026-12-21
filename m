From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] spirv-tools: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 11:52:55 +0000
Message-ID: <605473.patch.ee95eda94e36@nixpkgs.nixlore.dev>
In-Reply-To: <605473@nixpkgs.nixlore.dev>
References: <605473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605473/commits/ee95eda94e36f77d66426dd7dcae6cb9f21f50db
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/sp/spirv-tools/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/sp/spirv-tools/package.nix b/pkgs/by-name/sp/spirv-tools/package.nix
index e59feabbbff5..0ed058761647 100644
--- a/pkgs/by-name/sp/spirv-tools/package.nix
+++ b/pkgs/by-name/sp/spirv-tools/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   abseil-cpp,
+  bashNonInteractive,
   cmake,
   ctestCheckHook,
   gtest,
@@ -50,11 +51,17 @@ stdenv.mkDerivation (finalAttrs: {
     "dev"
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
     python3
   ];
 
+  # Shebang of bin/spirv-lesspipe.sh
+  buildInputs = lib.optional (lib.meta.availableOn stdenv.hostPlatform bashNonInteractive) bashNonInteractive;
+
   nativeCheckInputs = [
     ctestCheckHook
   ];
