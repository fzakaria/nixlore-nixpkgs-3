From: =?utf-8?q?Ga=C3=ABl_James?= <gaeljames@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] tang: don't require asciidoc-full
Date: Sat, 31 Oct 2026 10:21:06 +0000
Message-ID: <581328.patch.6339e3a42651@nixpkgs.nixlore.dev>
In-Reply-To: <581328@nixpkgs.nixlore.dev>
References: <581328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581328/commits/6339e3a426517ce5cf83a6dedb942d81f10b4fa4
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tang/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ta/tang/package.nix b/pkgs/by-name/ta/tang/package.nix
index 6b7980be892a..ea299222ace4 100644
--- a/pkgs/by-name/ta/tang/package.nix
+++ b/pkgs/by-name/ta/tang/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   pkg-config,
-  asciidoc-full,
+  asciidoc,
   jansson,
   jose,
   http-parser,
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   nativeBuildInputs = [
-    asciidoc-full
+    asciidoc
     meson
     ninja
     pkg-config
