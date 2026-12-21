From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] fcitx5-rime: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 13:47:27 +0000
Message-ID: <605547.patch.b83246a21108@nixpkgs.nixlore.dev>
In-Reply-To: <605547@nixpkgs.nixlore.dev>
References: <605547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605547/commits/b83246a21108cecd4119733235e8cd38fc206490
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/fc/fcitx5-rime/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fc/fcitx5-rime/package.nix b/pkgs/by-name/fc/fcitx5-rime/package.nix
index f0955e23c4a1..3045423c436f 100644
--- a/pkgs/by-name/fc/fcitx5-rime/package.nix
+++ b/pkgs/by-name/fc/fcitx5-rime/package.nix
@@ -27,15 +27,18 @@ stdenv.mkDerivation rec {
     "-DRIME_DATA_DIR=${placeholder "out"}/share/rime-data"
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
-    kdePackages.extra-cmake-modules
     pkg-config
     gettext
     zstd
   ];
 
   buildInputs = [
+    kdePackages.extra-cmake-modules
     fcitx5
     librime
   ];
