From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs_26: 26.15.0 -> 26.15.1
Date: Thu, 17 Dec 2026 14:09:37 +0000
Message-ID: <603783.patch.a80ac25e7ac2@nixpkgs.nixlore.dev>
In-Reply-To: <603783@nixpkgs.nixlore.dev>
References: <603783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603783/commits/a80ac25e7ac2a74fdffce2f7d596592fb62a66e8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 611f667e3964bf6fb3bd7f1e7e92051155cbb303)
---
 pkgs/development/web/nodejs/v26.nix | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/web/nodejs/v26.nix b/pkgs/development/web/nodejs/v26.nix
index 832f21221928..91e71f978122 100644
--- a/pkgs/development/web/nodejs/v26.nix
+++ b/pkgs/development/web/nodejs/v26.nix
@@ -19,8 +19,8 @@ let
       [ ];
 in
 buildNodejs {
-  version = "26.15.0";
-  sha256 = "b41e7fba2d7ecb25d3a6155bb6a4308023ac1df783e05ae078d3e24340235f4b";
+  version = "26.15.1";
+  sha256 = "d8c56403ffefb6540335541eb03261a3bb107ada6f4f5798b39890f35556e1f7";
   patches =
     (lib.optional (!(stdenv.hostPlatform.emulatorAvailable buildPackages)) (fetchpatch2 {
       url = "https://raw.githubusercontent.com/buildroot/buildroot/2f0c31bffdb59fb224387e35134a6d5e09a81d57/package/nodejs/nodejs-src/0003-include-obj-name-in-shared-intermediate.patch";
@@ -43,13 +43,6 @@ buildNodejs {
       ./use-correct-env-in-tests.patch
       ./bin-sh-node-run-v22.patch
       ./use-nix-codesign.patch
-
-      # TODO: remove once upstream has caught up with updated histogram support
-      (fetchpatch2 {
-        url = "https://github.com/nodejs/node/commit/9f57d91e42c7400cf0a5d22ea2aface1e9077531.patch?full_index=1";
-        hash = "sha256-9mDytOz3MLHr/yUMmGELN6lp4PWrq5KqpfjyYejYjBQ=";
-        excludes = [ "deps/*" ];
-      })
     ]
     ++ gypPatches;
 }
