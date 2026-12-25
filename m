From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] euphonica: add withMpd option for standalone player mode
Date: Fri, 25 Dec 2026 19:06:33 +0000
Message-ID: <607340.patch.0fad4a5f07f4@nixpkgs.nixlore.dev>
In-Reply-To: <607340@nixpkgs.nixlore.dev>
References: <607340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607340/commits/0fad4a5f07f455b71e41eec8d34dcec553d7ca35
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Euphonica's standalone mode spawns `mpd` from PATH, which fails when
mpd is not installed. Add an opt-in withMpd option that puts mpd on the
wrapper's PATH (as a suffix, so a user-provided mpd still takes
precedence).

Assisted-by: claude-opus-5-5
---
 pkgs/by-name/eu/euphonica/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/eu/euphonica/package.nix b/pkgs/by-name/eu/euphonica/package.nix
index 96b69a545237..aef121631e0d 100644
--- a/pkgs/by-name/eu/euphonica/package.nix
+++ b/pkgs/by-name/eu/euphonica/package.nix
@@ -27,6 +27,9 @@
   gnome,
   librsvg,
   webp-pixbuf-loader,
+  mpd,
+  # Provide mpd on PATH for the standalone player mode
+  withMpd ? false,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -55,6 +58,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   mesonBuildType = "release";
 
+  # Standalone mode spawns `mpd` from PATH; suffix so a user-provided mpd wins.
+  preFixup = lib.optionalString withMpd ''
+    gappsWrapperArgs+=(--suffix PATH : ${lib.makeBinPath [ mpd ]})
+  '';
+
   # Euphonica caches album art as WebP, and gdk-pixbuf's default loaders.cache
   # doesn't include a WebP loader, causing covers to fail to load repeatedly.
   # https://github.com/NixOS/nixpkgs/issues/557510
