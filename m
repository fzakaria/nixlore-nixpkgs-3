From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] shogihome: 1.30.0 -> 1.31.0
Date: Fri, 01 Jan 2027 12:27:41 +0000
Message-ID: <610128.patch.1cf3dbb1617c@nixpkgs.nixlore.dev>
In-Reply-To: <610128@nixpkgs.nixlore.dev>
References: <610128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610128/commits/1cf3dbb1617c726ca1ea7b21f84928ce696d7f0d
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/sh/shogihome/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sh/shogihome/package.nix b/pkgs/by-name/sh/shogihome/package.nix
index 499e3c484cea..48ee2a519490 100644
--- a/pkgs/by-name/sh/shogihome/package.nix
+++ b/pkgs/by-name/sh/shogihome/package.nix
@@ -30,16 +30,16 @@ let
 in
 buildNpmPackage (finalAttrs: {
   pname = "shogihome";
-  version = "1.30.0";
+  version = "1.31.0";
 
   src = fetchFromGitHub {
     owner = "sunfish-shogi";
     repo = "shogihome";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-h9cXoSuzVgWEY8asbWuzs5TNSE+ApzPtgVgp0EKS9SQ=";
+    hash = "sha256-uQ5eqnYndnIWZ1bqFOdgY4IQSzSbwZhYAwnt23uapGs=";
   };
 
-  npmDepsHash = "sha256-uH+eXMbEcdpmzqHW6Vix5SfxAEdLRcDEzakmhsYsgio=";
+  npmDepsHash = "sha256-HGHfn98PS3Wf5ItKFmDQB7UPee1AeKyQcb0o74fHQvc=";
 
   postPatch = ''
     substituteInPlace package.json \
@@ -52,8 +52,12 @@ buildNpmPackage (finalAttrs: {
   ''
   # Workaround for https://github.com/electron/electron/issues/31121
   + lib.optionalString stdenv.hostPlatform.isLinux ''
-    substituteInPlace src/background/proc/env.ts \
+    substituteInPlace src/background/proc/{env,path}.ts \
       --replace-fail 'process.resourcesPath' "'$out/share/lib/shogihome/resources'"
+
+    # electron-builder renames this file, but the app runs with the Electron from nixpkgs
+    substituteInPlace src/background/proc/path.ts \
+      --replace-fail 'LICENSE.electron.txt' 'LICENSE'
   '';
 
   env = {
