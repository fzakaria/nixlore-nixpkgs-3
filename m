From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] libxc: add finalAttrs, strictDeps, __structuredAttrs
Date: Wed, 16 Dec 2026 19:43:57 +0000
Message-ID: <603378.patch.018c7f54b3d5@nixpkgs.nixlore.dev>
In-Reply-To: <603378@nixpkgs.nixlore.dev>
References: <603378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603378/commits/018c7f54b3d516b65631eda38c131e5ad0b8ff2e
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libxc/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libxc/package.nix b/pkgs/by-name/li/libxc/package.nix
index b5cbb85b5e21..a345978ba811 100644
--- a/pkgs/by-name/li/libxc/package.nix
+++ b/pkgs/by-name/li/libxc/package.nix
@@ -17,7 +17,7 @@ let
   };
 
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "libxc";
   inherit version;
 
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
     owner = "libxc";
     repo = "libxc";
     rev = version;
-    hash = versionHashes."${version}";
+    hash = versionHashes."${finalAttrs.version}";
   };
 
   patches = lib.optionals (lib.versionOlder version "7.1.0") [
@@ -47,6 +47,9 @@ stdenv.mkDerivation rec {
     "dev"
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     perl
     cmake
@@ -92,4 +95,4 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ markuskowa ];
   };
-}
+})
