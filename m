From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qdigidoc: add wrapGAppsHook3 to avoid crash when opening file picker on GNOME
Date: Thu, 24 Dec 2026 11:17:34 +0000
Message-ID: <606861.patch.1740b3767ec0@nixpkgs.nixlore.dev>
In-Reply-To: <606861@nixpkgs.nixlore.dev>
References: <606861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606861/commits/1740b3767ec077ce4d01081036c81b09695d9001
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Opening any file picker currently crashes, when running the application
in GNOME.

Apply the same workaround as
https://github.com/NixOS/nixpkgs/pull/592599 for now, as more general
fixes like https://github.com/NixOS/nixpkgs/pull/563250 or
https://github.com/NixOS/nixpkgs/pull/271037 are still blocked.
---
 pkgs/by-name/qd/qdigidoc/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/qd/qdigidoc/package.nix b/pkgs/by-name/qd/qdigidoc/package.nix
index fc39b4bfa62f..9f4b0b6bd4d7 100644
--- a/pkgs/by-name/qd/qdigidoc/package.nix
+++ b/pkgs/by-name/qd/qdigidoc/package.nix
@@ -12,6 +12,7 @@
   openssl,
   pcsclite,
   qt6,
+  wrapGAppsHook3,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -35,6 +36,8 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     qt6.qttools
     qt6.wrapQtAppsHook
+    # workaround for https://github.com/NixOS/nixpkgs/issues/149812
+    wrapGAppsHook3
   ];
 
   buildInputs = [
