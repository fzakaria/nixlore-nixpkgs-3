From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kopia-ui: discover kopia exe via env var instead of hardcoding it
Date: Sun, 03 May 2026 02:15:54 +0000
Message-ID: <516018.patch.715cba8b0492@nixpkgs.nixlore.dev>
In-Reply-To: <516018@nixpkgs.nixlore.dev>
References: <516018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516018/commits/715cba8b04926b5ba7cc993de358e125a309e410
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/kopia-ui/fix-paths.patch | 2 +-
 pkgs/by-name/ko/kopia-ui/package.nix     | 6 +-----
 2 files changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ko/kopia-ui/fix-paths.patch b/pkgs/by-name/ko/kopia-ui/fix-paths.patch
index 8086285f0df4..01b633db0bb8 100644
--- a/pkgs/by-name/ko/kopia-ui/fix-paths.patch
+++ b/pkgs/by-name/ko/kopia-ui/fix-paths.patch
@@ -57,7 +57,7 @@ index c5963e41..30f72965 100644
 -    win: path.join(process.resourcesPath, "server", "kopia.exe"),
 -    linux: path.join(process.resourcesPath, "server", "kopia"),
 -  }[osShortName];
-+  return "KOPIA";
++  return process.env.KOPIA_EXECUTABLE;
  }
  export function selectByOS(x) {
    return x[osShortName];
diff --git a/pkgs/by-name/ko/kopia-ui/package.nix b/pkgs/by-name/ko/kopia-ui/package.nix
index e32b5af7e61b..6b4589b846de 100644
--- a/pkgs/by-name/ko/kopia-ui/package.nix
+++ b/pkgs/by-name/ko/kopia-ui/package.nix
@@ -38,10 +38,6 @@ buildNpmPackage {
 
   patches = [ ./fix-paths.patch ];
 
-  postPatch = ''
-    substituteInPlace public/utils.js --replace-fail KOPIA ${lib.getExe kopia}
-  '';
-
   buildPhase = ''
     runHook preBuild
     cp -r ${electron.dist} electron-dist
@@ -60,7 +56,7 @@ buildNpmPackage {
     cp -r ../dist/kopia-ui/*-unpacked/{locales,resources{,.pak}} $out/share/kopia
     install -Dm644 $src/icons/kopia.svg $out/share/icons/hicolor/scalable/apps/kopia.svg
     makeWrapper ${lib.getExe electron} $out/bin/kopia-ui \
-      --prefix PATH : ${lib.makeBinPath [ kopia ]} \
+      --set-default KOPIA_EXECUTABLE ${lib.getExe kopia} \
       --add-flags $out/share/kopia/resources/app.asar \
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
       --inherit-argv0
