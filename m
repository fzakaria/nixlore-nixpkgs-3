From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] fcitx5-table-extra: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 13:47:28 +0000
Message-ID: <605547.patch.f368526ffc01@nixpkgs.nixlore.dev>
In-Reply-To: <605547@nixpkgs.nixlore.dev>
References: <605547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605547/commits/f368526ffc0110a6bf07b13e027dfce95e8d4a9d
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/fc/fcitx5-table-extra/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fc/fcitx5-table-extra/package.nix b/pkgs/by-name/fc/fcitx5-table-extra/package.nix
index 476e8e455920..24606dec443a 100644
--- a/pkgs/by-name/fc/fcitx5-table-extra/package.nix
+++ b/pkgs/by-name/fc/fcitx5-table-extra/package.nix
@@ -22,17 +22,21 @@ stdenv.mkDerivation rec {
     hash = "sha256-xEWLzLzhsK+nuHJ+qDs5AENqMMV2IyyHA/giQTmQgro=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
     pkg-config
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
