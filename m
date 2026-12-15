From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] servo: use writableTmpDirAsHomeHook
Date: Tue, 15 Dec 2026 19:49:05 +0000
Message-ID: <602924.patch.b5d9950d641f@nixpkgs.nixlore.dev>
In-Reply-To: <602924@nixpkgs.nixlore.dev>
References: <602924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602924/commits/b5d9950d641fad511e9c26ffd08f2bacd6cb19dc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b43d9792023962085de440d6d17b5fb9fd167957)
---
 pkgs/by-name/se/servo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/servo/package.nix b/pkgs/by-name/se/servo/package.nix
index 3b5cbddc92a5..6cf0d9929c8a 100644
--- a/pkgs/by-name/se/servo/package.nix
+++ b/pkgs/by-name/se/servo/package.nix
@@ -21,6 +21,7 @@
   taplo,
   uv,
   which,
+  writableTmpDirAsHomeHook,
   yasm,
 
   # runtime deps
@@ -120,10 +121,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --replace-fail '"--target={clang_target}"' '"--target=${stdenv.hostPlatform.config}"'
   '';
 
-  # set `HOME` to a temp dir for write access
   # Fix invalid option errors during linking (https://github.com/mozilla/nixpkgs-mozilla/commit/c72ff151a3e25f14182569679ed4cd22ef352328)
   preConfigure = ''
-    export HOME=$TMPDIR
     unset AS
   '';
 
@@ -144,6 +143,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     taplo
     uv
     which
+    writableTmpDirAsHomeHook
     yasm
   ];
 
