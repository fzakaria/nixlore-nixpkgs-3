From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] orangefs: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 12:59:10 +0000
Message-ID: <605516.patch.7a43d1ad46ac@nixpkgs.nixlore.dev>
In-Reply-To: <605516@nixpkgs.nixlore.dev>
References: <605516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605516/commits/7a43d1ad46ac03fee78ab77c94992dfcb0490f37
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/or/orangefs/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/or/orangefs/package.nix b/pkgs/by-name/or/orangefs/package.nix
index 5c027a59fd19..3a0621921eb4 100644
--- a/pkgs/by-name/or/orangefs/package.nix
+++ b/pkgs/by-name/or/orangefs/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  bashNonInteractive,
   bison,
   flex,
   autoreconfHook,
@@ -23,6 +24,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-bWQFr/37dmGyz9wmzGhmBI44CgAhBLlbKGMXf25c7zY=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     bison
     flex
@@ -30,6 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
     autoreconfHook
   ];
   buildInputs = [
+    bashNonInteractive # Shebangs of pvfs2-start-all, pvfs2-gen-keys.sh and other scripts
     openssl
     db
     attr
