From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/22] guglielmo: install desktop entry
Date: Sat, 19 Dec 2026 14:19:40 +0000
Message-ID: <604678.patch.2e671a2332b2@nixpkgs.nixlore.dev>
In-Reply-To: <604678@nixpkgs.nixlore.dev>
References: <604678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604678/commits/2e671a2332b2de264cffb9134ec5f2630b75bb54
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-fable-5-2
---
 pkgs/by-name/gu/guglielmo/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/gu/guglielmo/package.nix b/pkgs/by-name/gu/guglielmo/package.nix
index 7cfb6eb426fa..7c47a60fb117 100644
--- a/pkgs/by-name/gu/guglielmo/package.nix
+++ b/pkgs/by-name/gu/guglielmo/package.nix
@@ -28,6 +28,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   postInstall = ''
     mv $out/linux-bin $out/bin
+
+    install -Dm644 ../etc/guglielmo.desktop -t $out/share/applications
+    install -Dm644 ../icons/guglielmo.png -t $out/share/icons/hicolor/256x256/apps
   '';
 
   nativeBuildInputs = [
