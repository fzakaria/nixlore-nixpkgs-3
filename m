From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] opencv: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 11:52:54 +0000
Message-ID: <605473.patch.abeadf405bef@nixpkgs.nixlore.dev>
In-Reply-To: <605473@nixpkgs.nixlore.dev>
References: <605473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605473/commits/abeadf405bef738f57c8c11674dbb73eba0a35bc
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/development/libraries/opencv/4.x.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
index 0a8bf4b4d7d5..615841fc9c78 100644
--- a/pkgs/development/libraries/opencv/4.x.nix
+++ b/pkgs/development/libraries/opencv/4.x.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   fetchFromGitHub,
+  bashNonInteractive,
   cmake,
   pkg-config,
   unzip,
@@ -342,6 +343,7 @@ effectiveStdenv.mkDerivation {
     '');
 
   buildInputs = [
+    bashNonInteractive # Shebang of setup_vars_opencv4.sh
     boost
     gflags
     glib
@@ -451,6 +453,9 @@ effectiveStdenv.mkDerivation {
 
   propagatedBuildInputs = optionals enablePython [ pythonPackages.numpy ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
     pkg-config
