From: "DarkOnion0" <darkonion0@clapot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] drawio: 32.6.10 -> 33.0.9
Date: Fri, 27 Nov 2026 21:48:55 +0000
Message-ID: <594352.patch.813ecbc4b7bb@nixpkgs.nixlore.dev>
In-Reply-To: <594352@nixpkgs.nixlore.dev>
References: <594352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594352/commits/813ecbc4b7bb30efc4b4a91650646fc92ff4f61c
X-GitHub-Login: DarkOnion0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/drawio/package.nix | 85 ++++++++++++++++--------------
 1 file changed, 46 insertions(+), 39 deletions(-)

diff --git a/pkgs/by-name/dr/drawio/package.nix b/pkgs/by-name/dr/drawio/package.nix
index fe6ffc5f332e..029a8cc8665e 100644
--- a/pkgs/by-name/dr/drawio/package.nix
+++ b/pkgs/by-name/dr/drawio/package.nix
@@ -2,55 +2,67 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchzip,
   fetchNpmDeps,
   makeDesktopItem,
   copyDesktopItems,
   npm-lockfile-fix,
   makeWrapper,
-  darwin,
   nodejs,
-  electron_44,
-  nix-update-script,
+  electron_45,
 }:
-
+let
+  dist =
+    rec {
+      x86_64-linux = {
+        hashSrc = "sha256-4KInWNa7ordsKMH9EFFKeQ89JnFiGRosjqvpIUtLdp0=";
+        hashCache = "sha256-9TcBCwkSmV8mMVdiE8WOor5cw++4pNW6v/m2LnkTYds=";
+      };
+      aarch64-linux = x86_64-linux;
+      aarch64-darwin = {
+        hash = "sha256-ppMiflr2ki98c3UL7E2k7n/PGP7/FmSRZso9NJpjeK4=";
+      };
+    }
+    ."${stdenv.hostPlatform.system}"
+      or (throw "drawio: No source for system: ${stdenv.hostPlatform.system}");
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "drawio";
-  version = "32.6.10";
-
-  src = fetchFromGitHub {
-    owner = "jgraph";
-    repo = "drawio-desktop";
-    rev = "v${finalAttrs.version}";
-    fetchSubmodules = true;
-    hash = "sha256-R8l0yxh7oyrjL/AbPE4xl2iwkM5czjGSIyApsTms1Y8=";
-  };
-
-  # `@electron/fuses` tries to run `codesign` and fails. Disable and use autoSignDarwinBinariesHook instead
-  postPatch = ''
-    substituteInPlace ./build/fuses.mjs \
-      --replace-fail "resetAdHocDarwinSignature:" "// resetAdHocDarwinSignature:"
-  '';
-
-  offlineCache = fetchNpmDeps {
+  version = "33.0.9";
+
+  src =
+    if !stdenv.hostPlatform.isDarwin then
+      fetchFromGitHub {
+        owner = "jgraph";
+        repo = "drawio-desktop";
+        rev = "v${finalAttrs.version}";
+        fetchSubmodules = true;
+        hash = dist.hashSrc;
+      }
+    else
+      fetchzip {
+        url = "https://github.com/jgraph/drawio-desktop/releases/download/v${finalAttrs.version}/draw.io-arm64-${finalAttrs.version}.zip";
+        inherit (dist) hash;
+        stripRoot = false;
+      };
+
+  offlineCache = lib.optionalString (!stdenv.hostPlatform.isDarwin) (fetchNpmDeps {
     src = finalAttrs.src;
-    hash = "sha256-N+htyaQHULcrZmSleIsmDB0GPxgod7OEhtHhl9PhSOQ=";
-  };
+    hash = dist.hashCache;
+  });
 
   nativeBuildInputs = [
-    npm-lockfile-fix
     makeWrapper
-    nodejs
   ]
   ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
+    npm-lockfile-fix
+    nodejs
     copyDesktopItems
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    darwin.autoSignDarwinBinariesHook
   ];
 
   env.ELECTRON_SKIP_BINARY_DOWNLOAD = true;
 
-  configurePhase = ''
+  configurePhase = lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
     runHook preConfigure
 
     export HOME="$TMPDIR"
@@ -62,21 +74,18 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postConfigure
   '';
 
-  buildPhase = ''
+  buildPhase = lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
     runHook preBuild
 
     electron_dist="$(mktemp -d)"
-    cp -r ${electron_44.dist}/. "$electron_dist"
+    cp -r ${electron_45.dist}/. "$electron_dist"
     chmod -R u+w "$electron_dist"
 
-    sed -i "/afterSign/d" electron-builder-linux-mac.json
-
     npm exec electron-builder -- \
       --dir \
       --config electron-builder-linux-mac.json \
       -c.electronDist="$electron_dist" \
-      -c.electronVersion=${electron_44.version} \
-      -c.mac.identity=null
+      -c.electronVersion=${electron_45.version}
 
     runHook postBuild
   '';
@@ -87,7 +96,7 @@ stdenv.mkDerivation (finalAttrs: {
   ''
   + lib.optionalString stdenv.hostPlatform.isDarwin ''
     mkdir -p $out/{Applications,bin}
-    mv dist/mac*/draw.io.app $out/Applications
+    mv ./draw.io.app $out/Applications
 
     # Symlinking `draw.io` doesn't work; seems to look for files in the wrong place.
     makeWrapper $out/Applications/draw.io.app/Contents/MacOS/draw.io $out/bin/drawio
@@ -98,7 +107,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     install -Dm644 build/icon.svg "$out/share/icons/hicolor/scalable/apps/drawio.svg"
 
-    makeWrapper '${electron_44}/bin/electron' "$out/bin/drawio" \
+    makeWrapper '${electron_45}/bin/electron' "$out/bin/drawio" \
       --add-flags "$out/share/lib/drawio/resources/app.asar" \
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
       --inherit-argv0
@@ -124,8 +133,6 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
-  passthru.updateScript = nix-update-script { };
-
   meta = {
     description = "Desktop version of draw.io for creating diagrams";
     homepage = "https://about.draw.io/";
