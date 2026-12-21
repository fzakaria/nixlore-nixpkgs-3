From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] fcitx5-lua: enable strictDeps
Date: Mon, 21 Dec 2026 13:47:26 +0000
Message-ID: <605547.patch.60cd65025f04@nixpkgs.nixlore.dev>
In-Reply-To: <605547@nixpkgs.nixlore.dev>
References: <605547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605547/commits/60cd65025f04a117ecaa03dbb6a207d829ea8921
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/fc/fcitx5-lua/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fc/fcitx5-lua/package.nix b/pkgs/by-name/fc/fcitx5-lua/package.nix
index b2ed634fa1f2..d3fbc4969ec1 100644
--- a/pkgs/by-name/fc/fcitx5-lua/package.nix
+++ b/pkgs/by-name/fc/fcitx5-lua/package.nix
@@ -27,14 +27,16 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-YelfFE9RNQbsZm81TauleQxyiR3qOquLRHpQa9kyqEU=";
   };
 
+  strictDeps = true;
+
   nativeBuildInputs = [
     cmake
     pkg-config
-    kdePackages.extra-cmake-modules
     gettext
   ];
 
   buildInputs = [
+    kdePackages.extra-cmake-modules
     fcitx5
     lua
   ];
