From: "axodentally" <24368475+Axolord@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] teamviewer: fix teamviewerd startup
Date: Wed, 16 Dec 2026 10:23:08 +0000
Message-ID: <603136.patch.3012ab5c8219@nixpkgs.nixlore.dev>
In-Reply-To: <603136@nixpkgs.nixlore.dev>
References: <603136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603136/commits/3012ab5c82193da0d3138295eb83bba203de298c
X-GitHub-Login: axodentally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Teamviewer introduced a wrapper script `wrapstdc++` that can use a
bundled c++ stdlib in some cases. But in combination with wrapProgram
it cannot find the original executeable anymore.
This wrapper is not needed in nixos and is therefor removed.

Assisted-by: GPT-6.2-sol / GPT-6.3-astra
(cherry picked from commit 881850f61ab804321610380aa8d0387e374385c8)
---
 pkgs/by-name/te/teamviewer/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/te/teamviewer/package.nix b/pkgs/by-name/te/teamviewer/package.nix
index ed64b291f76b..b840d4b240dc 100644
--- a/pkgs/by-name/te/teamviewer/package.nix
+++ b/pkgs/by-name/te/teamviewer/package.nix
@@ -61,6 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
     libsForQt5.wrapQtAppsHook
   ];
   buildInputs = [
+    stdenv.cc.cc.lib
     minizip
     icu63
     nss
@@ -76,6 +77,16 @@ stdenv.mkDerivation (finalAttrs: {
       $out/share/teamviewer/config \
       $out/share/teamviewer/tv_bin/script/{teamviewer_setup,teamviewerd.sysv,teamviewerd.service,teamviewerd.*.conf,tv-delayed-start.sh}
 
+    # wrapstdc++ derives the executable name from $0, which wrapProgram changes.
+    # Link directly to the binaries (also used by tvw_libcheck) and let
+    # autoPatchelfHook resolve the C++ runtime from Nixpkgs.
+    find "$out/share/teamviewer/tv_bin" -lname '*/wrapstdc++' | while IFS= read -r launcher; do
+      ln -sfn "_$(basename "$launcher")" "$launcher"
+      assertExecutable "$launcher"
+    done
+    rm "$out/share/teamviewer/tv_bin/script/wrapstdc++" \
+      "$out/share/teamviewer/tv_bin/lib"/{libstdc++.so.*,libgcc_s.so.1}
+
     # The legacy wl-shell plugin needs libQt6WlShellIntegration.so.6, which TeamViewer omits.
     rm "$out/share/teamviewer/tv_bin/RTlib/qt/plugins/wayland-shell-integration/libwl-shell-plugin.so"
 
