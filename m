From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 091/100] heroic-unwrapped: support all Linux platforms
Date: Sun, 11 Jan 2026 05:18:48 +0000
Message-ID: <478929.patch.315780ffb27e@nixpkgs.nixlore.dev>
In-Reply-To: <478929@nixpkgs.nixlore.dev>
References: <478929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478929/commits/315780ffb27eef0da04395d1ec242ecb5c6dd4cb
X-GitHub-Login: DeimElias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/heroic-unwrapped/package.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/by-name/he/heroic-unwrapped/package.nix b/pkgs/by-name/he/heroic-unwrapped/package.nix
index 2cd14b02baa4..aef236ac17b3 100644
--- a/pkgs/by-name/he/heroic-unwrapped/package.nix
+++ b/pkgs/by-name/he/heroic-unwrapped/package.nix
@@ -156,8 +156,6 @@ stdenv.mkDerivation (finalAttrs: {
     "--add-flags"
     # Electron >= 38 runs natively on Wayland by default, so don't gate on NIXOS_OZONE_WL.
     "\${WAYLAND_DISPLAY:+--enable-features=WaylandWindowDecorations --enable-wayland-ime=true}"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isx86_64 [
     "--suffix"
     "PATH"
     ":"
@@ -186,10 +184,7 @@ stdenv.mkDerivation (finalAttrs: {
       baksa
     ];
     # Heroic may work on nix-darwin, but it needs a dedicated maintainer for the platform.
-    platforms = [
-      "aarch64-linux"
-      "x86_64-linux"
-    ];
+    platforms = lib.platforms.linux;
     mainProgram = "heroic";
   };
 })
