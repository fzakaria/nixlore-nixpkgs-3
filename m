From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/52] libretro.mame2016: fix build on darwin
Date: Sun, 04 Oct 2026 18:43:54 +0000
Message-ID: <570239.patch.351f7362d4a7@nixpkgs.nixlore.dev>
In-Reply-To: <570239@nixpkgs.nixlore.dev>
References: <570239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570239/commits/351f7362d4a7a80ee2f1c3f7704d4f9c9fe42590
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/li/libretroPackages/cores/mame2016.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/mame2016.nix b/pkgs/by-name/li/libretroPackages/cores/mame2016.nix
index 9be510084a21..d4488b7f42db 100644
--- a/pkgs/by-name/li/libretroPackages/cores/mame2016.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/mame2016.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   alsa-lib,
   fetchFromGitHub,
   mkLibretroCore,
@@ -20,10 +21,15 @@ mkLibretroCore {
   postPatch = ''
     rm -r 3rdparty/rapidjson
     ln -s ${lib.getInclude rapidjson} 3rdparty/rapidjson
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # Use the compiler and the deployment target of nixpkgs
+    sed -i 3rdparty/genie/build/gmake.darwin/genie.make \
+      -e 's/gcc$/cc/; s/g++$/c++/; s/ -mmacosx-version-min=[0-9.]*//'
   '';
 
   extraNativeBuildInputs = [ python3 ];
-  extraBuildInputs = [ alsa-lib ];
+  extraBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ alsa-lib ];
   makeFlags = [ "PYTHON_EXECUTABLE=python3" ];
 
   env = {
