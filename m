From: "axodentally" <24368475+Axolord@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] teamviewer: fix teamviewerd startup
Date: Mon, 14 Dec 2026 16:32:33 +0000
Message-ID: <602385.patch.1f41492a238b@nixpkgs.nixlore.dev>
In-Reply-To: <602385@nixpkgs.nixlore.dev>
References: <602385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602385/commits/1f41492a238bae864a4d8e989fce4ea49c261299
X-GitHub-Login: axodentally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Teamviewer introduced a wrapper script `wrapstdc++` that can use a
bundled c++ stdlib in some cases. But in combination with wrapProgram
it cannot find the original executeable anymore.
This wrapper is not needed in nixos and is therefor removed.

Assisted-by: GPT-6.2-sol / GPT-6.3-astra
---
 pkgs/by-name/te/teamviewer/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/te/teamviewer/package.nix b/pkgs/by-name/te/teamviewer/package.nix
index 5cd9c88e0652..390a19f737fb 100644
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
@@ -76,6 +77,17 @@ stdenv.mkDerivation (finalAttrs: {
       $out/share/teamviewer/config \
       $out/share/teamviewer/tv_bin/script/{teamviewer_setup,teamviewerd.sysv,teamviewerd.service,teamviewerd.*.conf,tv-delayed-start.sh}
 
+    # wrapstdc++ derives the executable name from $0, which wrapProgram changes.
+    # Link directly to the binaries (also used by tvw_libcheck) and let
+    # autoPatchelfHook resolve the C++ runtime from Nixpkgs.
+    find "$out/share/teamviewer/tv_bin" -lname '*/wrapstdc++' | while IFS= read -r launcher; do
+      ln -sfn "_$(basename "$launcher")" "$launcher"
+      assertExecutable "$launcher"
+      test -x "$launcher"
+    done
+    rm "$out/share/teamviewer/tv_bin/script/wrapstdc++" \
+      "$out/share/teamviewer/tv_bin/lib"/{libstdc++.so.*,libgcc_s.so.1}
+
     # The legacy wl-shell plugin needs libQt6WlShellIntegration.so.6, which TeamViewer omits.
     rm "$out/share/teamviewer/tv_bin/RTlib/qt/plugins/wayland-shell-integration/libwl-shell-plugin.so"
 
