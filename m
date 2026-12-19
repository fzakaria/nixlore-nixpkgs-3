From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/22] ezquake: install desktop entry
Date: Sat, 19 Dec 2026 14:19:38 +0000
Message-ID: <604678.patch.30cd4388388f@nixpkgs.nixlore.dev>
In-Reply-To: <604678@nixpkgs.nixlore.dev>
References: <604678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604678/commits/30cd4388388fece0989e3668fdf507342482c93b
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-fable-5-2
---
 pkgs/by-name/ez/ezquake/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/ez/ezquake/package.nix b/pkgs/by-name/ez/ezquake/package.nix
index d859ac2d70b6..ec8941e4aa85 100644
--- a/pkgs/by-name/ez/ezquake/package.nix
+++ b/pkgs/by-name/ez/ezquake/package.nix
@@ -70,6 +70,16 @@ stdenv.mkDerivation (finalAttrs: {
       runHook postInstall
     '';
 
+  postInstall = ''
+    install -Dm644 ../dist/linux/io.github.ezQuake.desktop -t $out/share/applications
+    substituteInPlace $out/share/applications/io.github.ezQuake.desktop \
+      --replace-fail "Exec=ezquake.sh" "Exec=ezquake"
+    for size in 48 64 128; do
+      install -Dm644 ../dist/linux/io.github.ezQuake.$size.png \
+        $out/share/icons/hicolor/''${size}x$size/apps/io.github.ezQuake.png
+    done
+  '';
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
