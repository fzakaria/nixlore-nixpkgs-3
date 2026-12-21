From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] fcitx5-table-other: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 13:47:29 +0000
Message-ID: <605547.patch.74191c091d8c@nixpkgs.nixlore.dev>
In-Reply-To: <605547@nixpkgs.nixlore.dev>
References: <605547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605547/commits/74191c091d8c9921c46ec106ef2a544e0c7ba20e
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/fc/fcitx5-table-other/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fc/fcitx5-table-other/package.nix b/pkgs/by-name/fc/fcitx5-table-other/package.nix
index d7c81d049382..9948ca1d11f0 100644
--- a/pkgs/by-name/fc/fcitx5-table-other/package.nix
+++ b/pkgs/by-name/fc/fcitx5-table-other/package.nix
@@ -21,16 +21,20 @@ stdenv.mkDerivation rec {
     hash = "sha256-WkofkNwT4qtcztspLXY/ysC03Y4PltoNpvvoYtuC2E4=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
-    kdePackages.extra-cmake-modules
     gettext
-    libime
-    fcitx5
+    libime # libime_tabledict
   ];
 
   buildInputs = [
+    kdePackages.extra-cmake-modules
     boost
+    libime
+    fcitx5
   ];
 
   meta = {
