From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpclient: 3.7.1 -> 3.8.0
Date: Fri, 01 Jan 2027 00:13:20 +0000
Message-ID: <609986.patch.849ac88ccd69@nixpkgs.nixlore.dev>
In-Reply-To: <609986@nixpkgs.nixlore.dev>
References: <609986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609986/commits/849ac88ccd694c6d28c17a6fdb20d154ef6f2791
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also pull an upstream patch to fix the dashboard panic test

(cherry picked from commit a9eb8ebb595d4a895ba487f29127c47be0790681)
---
 pkgs/by-name/gp/gpclient/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gp/gpclient/package.nix b/pkgs/by-name/gp/gpclient/package.nix
index f4792effbeba..8f04f755ff3a 100644
--- a/pkgs/by-name/gp/gpclient/package.nix
+++ b/pkgs/by-name/gp/gpclient/package.nix
@@ -3,6 +3,7 @@
   rustPlatform,
   stdenv,
   fetchFromGitHub,
+  fetchpatch2,
   atk,
   autoconf,
   automake,
@@ -63,17 +64,17 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gpclient";
-  version = "3.7.1";
+  version = "3.8.0";
 
   src = fetchFromGitHub {
     owner = "yuezk";
     repo = "GlobalProtect-openconnect";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iqKaXx7INfhlOEz5Boh45CJTsB5fxHkDR7rmpP8FOoI=";
+    hash = "sha256-3YzFXVT4DE2syBhqYeOLAsFvbq5U/xzIY7xXxEI9yeg=";
     fetchSubmodules = true;
   };
 
-  cargoHash = "sha256-y+3+O0kW+s9NQmUpIpIIzFXbJ3n6yCUicGwyOVd6Iok=";
+  cargoHash = "sha256-gs94jhHU7XJcxLyD5Xc2TABEHYH3d2XAS0MGo0/jMic=";
 
   passthru.updateScript = nix-update-script {
     extraArgs = [ "--use-github-releases" ];
@@ -137,6 +138,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     (replaceVars ./diagnostics-runtime.patch {
       inherit runtimeShell runtimePath;
     })
+    (fetchpatch2 {
+      url = "https://github.com/yuezk/GlobalProtect-openconnect/commit/4d9cfccd1a29091f475a331a655b12a0ccc927a6.patch?full_index=1";
+      hash = "sha256-bv8FzBRnDupnBhaJ8czLkRWW4uKmE7SWdStBlecanrE=";
+    })
   ];
 
   postPatch = ''
