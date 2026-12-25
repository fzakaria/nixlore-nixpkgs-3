From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] obs-studio: use system rnnoise on Linux
Date: Fri, 25 Dec 2026 11:31:03 +0000
Message-ID: <607192.patch.fbcd028cbb5d@nixpkgs.nixlore.dev>
In-Reply-To: <607192@nixpkgs.nixlore.dev>
References: <607192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607192/commits/fbcd028cbb5dd1740f87d2c143780e9b7d4a6b72
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ob/obs-studio/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ob/obs-studio/package.nix b/pkgs/by-name/ob/obs-studio/package.nix
index 2731e7b00af9..f411df75a00c 100644
--- a/pkgs/by-name/ob/obs-studio/package.nix
+++ b/pkgs/by-name/ob/obs-studio/package.nix
@@ -175,6 +175,7 @@ stdenv.mkDerivation (finalAttrs: {
     asio
     libdatachannel
     qrcodegencpp
+    rnnoise
     uthash
   ]
   ++ optionals isLinux [
@@ -191,7 +192,6 @@ stdenv.mkDerivation (finalAttrs: {
     # OBS wants at least the macOS 26.5 SDK, and runs on macOS 13 and later.
     apple-sdk_26
     (darwinMinVersionHook "13.0")
-    rnnoise
     freetype
     libiconv
   ]
