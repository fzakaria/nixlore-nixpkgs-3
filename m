From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] surge: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 12:24:18 +0000
Message-ID: <605491.patch.3b0502be5697@nixpkgs.nixlore.dev>
In-Reply-To: <605491@nixpkgs.nixlore.dev>
References: <605491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605491/commits/3b0502be5697c353d5dc90d7e54a193998a82c87
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/su/surge/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/su/surge/package.nix b/pkgs/by-name/su/surge/package.nix
index d8f039bf1e12..b5f360ee5cf0 100644
--- a/pkgs/by-name/su/surge/package.nix
+++ b/pkgs/by-name/su/surge/package.nix
@@ -50,11 +50,15 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
     gitMinimal
     pkg-config
     python3
+    rsync
   ];
 
   buildInputs = [
@@ -67,7 +71,6 @@ stdenv.mkDerivation (finalAttrs: {
     libxcb-keysyms
     zenity
     curl
-    rsync
   ];
 
   # Fix build with gcc 15
