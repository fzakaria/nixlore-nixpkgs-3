From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] irori-unwrapped: add darwin app bundle
Date: Tue, 15 Dec 2026 04:54:36 +0000
Message-ID: <602633.patch.b79ebf322832@nixpkgs.nixlore.dev>
In-Reply-To: <602633@nixpkgs.nixlore.dev>
References: <602633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602633/commits/b79ebf32283231a4268a1078a24dc12f8d3e5f47
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ir/irori-unwrapped/package.nix | 41 ++++++++++++++++-----
 1 file changed, 31 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ir/irori-unwrapped/package.nix b/pkgs/by-name/ir/irori-unwrapped/package.nix
index 1e9b7fd21ee0..cfda2d97f27f 100644
--- a/pkgs/by-name/ir/irori-unwrapped/package.nix
+++ b/pkgs/by-name/ir/irori-unwrapped/package.nix
@@ -31,6 +31,7 @@
   pkg-config,
   procps,
   pulseaudio,
+  python3,
   rustPlatform,
   sqlite,
   udev,
@@ -68,6 +69,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     makeBinaryWrapper
     pkg-config
   ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ python3 ]
   ++ lib.optionals (withWebLogin && stdenv.hostPlatform.isLinux) [ wrapGAppsHook3 ];
 
   buildInputs = [
@@ -117,15 +119,32 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=palette::tests::ui::finds_games_by_search_and_follows_the_running_ones"
   ];
 
-  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
-    install -Dm644 packaging/irori.desktop -t $out/share/applications
-    install -Dm644 packaging/session/irori-session.desktop -t $out/share/wayland-sessions
-    substituteInPlace $out/share/wayland-sessions/irori-session.desktop \
-      --replace-fail "Exec=irori-session" "Exec=$out/bin/irori-session"
-    install -Dm644 packaging/irori.svg -t $out/share/icons/hicolor/scalable/apps
-    install -Dm644 packaging/irori-symbolic.svg -t $out/share/icons/hicolor/symbolic/apps
-    install -Dm644 packaging/linux/app.irori.Irori.metainfo.xml -t $out/share/metainfo
-  '';
+  postInstall =
+    lib.optionalString stdenv.hostPlatform.isLinux ''
+      install -Dm644 packaging/irori.desktop -t $out/share/applications
+      install -Dm644 packaging/session/irori-session.desktop -t $out/share/wayland-sessions
+      substituteInPlace $out/share/wayland-sessions/irori-session.desktop \
+        --replace-fail "Exec=irori-session" "Exec=$out/bin/irori-session"
+      install -Dm644 packaging/irori.svg -t $out/share/icons/hicolor/scalable/apps
+      install -Dm644 packaging/irori-symbolic.svg -t $out/share/icons/hicolor/symbolic/apps
+      install -Dm644 packaging/linux/app.irori.Irori.metainfo.xml -t $out/share/metainfo
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      app=$out/Applications/Irori.app
+      mkdir -p $app/Contents/{MacOS,Resources}
+      mv $out/bin/* $app/Contents/MacOS
+      install -Dm644 packaging/irori.icns -t $app/Contents/Resources
+      # Upstream's Info.plist: the irori:// scheme and the folder access prompts
+      python3 -c '
+      import plistlib, sys
+      sys.path.insert(0, "packaging")
+      from package import macos_info
+      info = macos_info(sys.argv[1])
+      info["CFBundleIconFile"] = "irori.icns"
+      plistlib.dump(info, open(sys.argv[2], "wb"))
+      ' ${finalAttrs.version} $app/Contents/Info.plist
+      makeWrapper $app/Contents/MacOS/irori $out/bin/irori
+    '';
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
@@ -141,7 +160,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
       } $out/bin/irori
     ''
     + ''
-      wrapProgram $out/bin/irori \
+      wrapProgram ${
+        if stdenv.hostPlatform.isDarwin then "$out/Applications/Irori.app/Contents/MacOS" else "$out/bin"
+      }/irori \
         --prefix PATH : ${
           lib.makeBinPath (
             [
