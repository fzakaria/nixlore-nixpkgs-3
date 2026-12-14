From: "myul" <hdx0729@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fcitx5-vinput: build the Chinese Qt translation
Date: Mon, 14 Dec 2026 03:11:04 +0000
Message-ID: <602165.patch.58c637e9736f@nixpkgs.nixlore.dev>
In-Reply-To: <602165@nixpkgs.nixlore.dev>
References: <602165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602165/commits/58c637e9736f22a4cb9c8b99d61427717419c9b3
X-GitHub-Login: mtul0729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The CMake build only generates and installs zh_CN.qm when Qt Linguist tools or lrelease are available. Without qttools the GUI silently falls back to English.
---
 pkgs/by-name/fc/fcitx5-vinput/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fc/fcitx5-vinput/package.nix b/pkgs/by-name/fc/fcitx5-vinput/package.nix
index 482c39470640..5c467167ac0a 100644
--- a/pkgs/by-name/fc/fcitx5-vinput/package.nix
+++ b/pkgs/by-name/fc/fcitx5-vinput/package.nix
@@ -44,6 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     fcitx5
     makeBinaryWrapper
     qt6.wrapQtAppsHook
+    qt6.qttools
     autoPatchelfHook
     clang
     mold
