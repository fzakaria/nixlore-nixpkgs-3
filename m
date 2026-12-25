From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qdigidoc: add wrapGAppsHook3 to avoid crash when opening file picker on GNOME
Date: Fri, 25 Dec 2026 21:40:40 +0000
Message-ID: <607406.patch.3209a4556924@nixpkgs.nixlore.dev>
In-Reply-To: <607406@nixpkgs.nixlore.dev>
References: <607406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607406/commits/3209a4556924d7e349583504ae776c2b48d97a6d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Opening any file picker currently crashes, when running the application
in GNOME.

Apply the same workaround as
https://github.com/NixOS/nixpkgs/pull/592599 for now, as more general
fixes like https://github.com/NixOS/nixpkgs/pull/563250 or
https://github.com/NixOS/nixpkgs/pull/271037 are still blocked.

(cherry picked from commit 1740b3767ec077ce4d01081036c81b09695d9001)
---
 pkgs/by-name/qd/qdigidoc/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/qd/qdigidoc/package.nix b/pkgs/by-name/qd/qdigidoc/package.nix
index 974028a48e1d..858bfa1f2a4f 100644
--- a/pkgs/by-name/qd/qdigidoc/package.nix
+++ b/pkgs/by-name/qd/qdigidoc/package.nix
@@ -12,6 +12,7 @@
   openssl,
   pcsclite,
   qt6,
+  wrapGAppsHook3,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -32,6 +33,8 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     qt6.qttools
     qt6.wrapQtAppsHook
+    # workaround for https://github.com/NixOS/nixpkgs/issues/149812
+    wrapGAppsHook3
   ];
 
   buildInputs = [
