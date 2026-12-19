From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/22] seer: install desktop entry
Date: Sat, 19 Dec 2026 14:19:49 +0000
Message-ID: <604678.patch.71da30fa2f7e@nixpkgs.nixlore.dev>
In-Reply-To: <604678@nixpkgs.nixlore.dev>
References: <604678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604678/commits/71da30fa2f7ef319ccddf1559956d7777aea7550
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-fable-5-2
---
 pkgs/by-name/se/seer/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/se/seer/package.nix b/pkgs/by-name/se/seer/package.nix
index 5e9ed85f4a1e..5160aec1e54f 100644
--- a/pkgs/by-name/se/seer/package.nix
+++ b/pkgs/by-name/se/seer/package.nix
@@ -35,6 +35,14 @@ stdenv.mkDerivation (finalAttrs: {
     kdePackages.wrapQtAppsHook
   ];
 
+  cmakeFlags = [
+    (lib.cmakeBool "CONFIG_SEER_INSTALL_ICONS" true)
+  ];
+
+  postInstall = ''
+    install -Dm644 ../resources/seergdb.desktop -t $out/share/applications
+  '';
+
   meta = {
     description = "Qt gui frontend for GDB";
     mainProgram = "seergdb";
