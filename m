From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 061/100] libdivide: fix mistakes in packaging
Date: Tue, 29 Dec 2026 20:23:45 +0000
Message-ID: <609091.patch.0f830e55b0b1@nixpkgs.nixlore.dev>
In-Reply-To: <609091@nixpkgs.nixlore.dev>
References: <609091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609091/commits/0f830e55b0b1fd6a7755ca5aa29df1f4ca4caf0e
X-GitHub-Login: charmoniumQ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libdivide/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/libdivide/package.nix b/pkgs/by-name/li/libdivide/package.nix
index 7f5e0da520b8..14ce9c53b34c 100644
--- a/pkgs/by-name/li/libdivide/package.nix
+++ b/pkgs/by-name/li/libdivide/package.nix
@@ -5,7 +5,7 @@
   cmake,
 }:
 
-clangStdenv.mkDerivation rec {
+clangStdenv.mkDerivation (finalAttrs: {
   pname = "libdivide";
   version = "5.4.0";
 
@@ -15,7 +15,7 @@ clangStdenv.mkDerivation rec {
   src = pkgs.fetchFromGitHub {
     owner = "ridiculousfish";
     repo = "libdivide";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-caEHdgSW3I0onp/XErXtduckpFCXwrcCvMctdtJKfh8=";
   };
 
@@ -24,11 +24,12 @@ clangStdenv.mkDerivation rec {
   meta = {
     description = "Fast integer division by constants";
     homepage = "https://github.com/ridiculousfish/libdivide";
+    changelog = "https://github.com/ridiculousfish/libdivide/releases/tag/${finalAttrs.src.tag}";
     license = [
       lib.licenses.boost
       lib.licenses.zlib
     ];
     platforms = lib.platforms.linux;
-    maintainers = [ ];
+    teams = [ lib.teams.rocm ];
   };
-}
+})
