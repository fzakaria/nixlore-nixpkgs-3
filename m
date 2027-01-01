From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] shogihome: fix passing commandLineArgs to the wrapper
Date: Fri, 01 Jan 2027 12:27:42 +0000
Message-ID: <610128.patch.efde1f9a2a7d@nixpkgs.nixlore.dev>
In-Reply-To: <610128@nixpkgs.nixlore.dev>
References: <610128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610128/commits/efde1f9a2a7d776f67f1e8e87c5e622a3c35847a
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/sh/shogihome/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sh/shogihome/package.nix b/pkgs/by-name/sh/shogihome/package.nix
index 48ee2a519490..815d881d3086 100644
--- a/pkgs/by-name/sh/shogihome/package.nix
+++ b/pkgs/by-name/sh/shogihome/package.nix
@@ -119,7 +119,7 @@ buildNpmPackage (finalAttrs: {
     makeWrapper '${lib.getExe electron}' "$out/bin/shogihome" \
       --add-flags "$out/share/lib/shogihome/resources/app.asar" \
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
-      --add-flags ${lib.escapeShellArgs commandLineArgs} \
+      --add-flags ${lib.escapeShellArg commandLineArgs} \
       --inherit-argv0
   ''
   + lib.optionalString stdenv.hostPlatform.isDarwin ''
