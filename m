From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 61/67] libdivide: fix mistakes in packaging
Date: Mon, 07 Dec 2026 13:05:47 +0000
Message-ID: <598757.patch.0f830e55b0b1@nixpkgs.nixlore.dev>
In-Reply-To: <598757@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757/commits/0f830e55b0b1fd6a7755ca5aa29df1f4ca4caf0e
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207130547.JXp51qtamATOYJPwbV-o3wwAn05vEkFJjZw6RKfHogU@z>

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
