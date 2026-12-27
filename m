From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] beekeeper-studio: fix Vulkan driver discovery
Date: Sun, 27 Dec 2026 22:14:38 +0000
Message-ID: <608241.patch.425ed5e5c1ff@nixpkgs.nixlore.dev>
In-Reply-To: <608241@nixpkgs.nixlore.dev>
References: <608241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608241/commits/425ed5e5c1ff9e477b0cba037cc8509306ef270d
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/by-name/be/beekeeper-studio/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/be/beekeeper-studio/package.nix b/pkgs/by-name/be/beekeeper-studio/package.nix
index 6b28980bd854..bb5cbee55c4e 100644
--- a/pkgs/by-name/be/beekeeper-studio/package.nix
+++ b/pkgs/by-name/be/beekeeper-studio/package.nix
@@ -100,7 +100,6 @@ stdenv.mkDerivation (finalAttrs: {
     alsa-lib
     expat
     libgbm
-    vulkan-loader
     krb5
     unixodbc
   ];
@@ -116,6 +115,10 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail '"/opt/Beekeeper Studio/beekeeper-studio"' "beekeeper-studio"
     mkdir -p $out/opt $out/bin
     cp -r opt/"Beekeeper Studio" $out/opt/beekeeper-studio
+
+    # The bundled Vulkan loader cannot find drivers on NixOS.
+    ln -sf -t $out/opt/beekeeper-studio ${lib.getLib vulkan-loader}/lib/libvulkan.so.1
+
     makeWrapper $out/opt/beekeeper-studio/beekeeper-studio-bin $out/bin/beekeeper-studio \
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
   ''
