From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/22] limesuite: install desktop entry
Date: Sat, 19 Dec 2026 14:19:44 +0000
Message-ID: <604678.patch.700825948c3b@nixpkgs.nixlore.dev>
In-Reply-To: <604678@nixpkgs.nixlore.dev>
References: <604678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604678/commits/700825948c3b7beee7397a5b4ec60eece4d3ec54
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-fable-5-2
---
 pkgs/by-name/li/limesuite/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/li/limesuite/package.nix b/pkgs/by-name/li/limesuite/package.nix
index c36c9c9e371a..9eb1b8ad5d34 100644
--- a/pkgs/by-name/li/limesuite/package.nix
+++ b/pkgs/by-name/li/limesuite/package.nix
@@ -65,6 +65,13 @@ stdenv.mkDerivation rec {
   postInstall = ''
     install -Dm444 -t $out/lib/udev/rules.d ../udev-rules/64-limesuite.rules
     install -Dm444 -t $out/share/limesuite bin/Release/lms7suite_mcu/*
+  ''
+  + lib.optionalString withGui ''
+    install -Dm644 ../Desktop/lime-suite.desktop -t $out/share/applications
+    for size in 16 22 32 48 64 128; do
+      install -Dm644 ../Desktop/lime-suite-$size.png \
+        $out/share/icons/hicolor/''${size}x$size/apps/lime-suite.png
+    done
   '';
 
   meta = {
