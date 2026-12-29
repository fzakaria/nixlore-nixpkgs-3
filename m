From: "fliiiix" <hi@l33t.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darkice: 1.6 -> 1.8
Date: Tue, 29 Dec 2026 07:35:45 +0000
Message-ID: <608835.patch.448bcb270bda@nixpkgs.nixlore.dev>
In-Reply-To: <608835@nixpkgs.nixlore.dev>
References: <608835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608835/commits/448bcb270bdac3aa4520101cb5ff0a853629e4f4
X-GitHub-Login: fliiiix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/darkice/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/da/darkice/package.nix b/pkgs/by-name/da/darkice/package.nix
index 6561f537bb3e..d9b1afc5f0ae 100644
--- a/pkgs/by-name/da/darkice/package.nix
+++ b/pkgs/by-name/da/darkice/package.nix
@@ -17,15 +17,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "darkice";
-  version = "1.6";
+  version = "1.8";
 
   src = fetchFromGitHub {
     owner = "rafael2k";
     repo = "darkice";
     tag = "v${finalAttrs.version}";
-    sha256 = "sha256-THsw7N80hkcKQmU3spUhTEuCHbGw+pkh3MPp5Isnk7c=";
+    sha256 = "sha256-QOb77OcS+Nv0HeCAMBCtPJn1ynmx4PV3KOJUkE7Jr7o=";
   };
-  sourceRoot = "source/darkice/trunk";
+  sourceRoot = "source/darkice";
 
   nativeBuildInputs = [
     autoreconfHook
@@ -42,6 +42,10 @@ stdenv.mkDerivation (finalAttrs: {
     lame
   ];
 
+  # NOTE: Virtual overloading is used in interesting ways in upstream
+  # suppressing this to get more meaningful output
+  env.NIX_CFLAGS_COMPILE = "-Wno-overloaded-virtual";
+
   configureFlags = [
     "--with-faac-prefix=${faac}"
     "--with-lame-prefix=${lame.lib}"
