From: "Leo Newton" <leo.newton@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] flipclock-glass: init at 1.0.1
Date: Fri, 01 Jan 2027 01:21:53 +0000
Message-ID: <610014.patch.b62d4de02d33@nixpkgs.nixlore.dev>
In-Reply-To: <610014@nixpkgs.nixlore.dev>
References: <610014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610014/commits/b62d4de02d3343a967ca944cf117b007c7c6a9a0
X-GitHub-Login: leonewt0n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/fl/flipclock-glass/package.nix | 77 +++++++++++++++++++++
 1 file changed, 77 insertions(+)
 create mode 100644 pkgs/by-name/fl/flipclock-glass/package.nix

diff --git a/pkgs/by-name/fl/flipclock-glass/package.nix b/pkgs/by-name/fl/flipclock-glass/package.nix
new file mode 100644
index 000000000000..f8d8dbc6bc01
--- /dev/null
+++ b/pkgs/by-name/fl/flipclock-glass/package.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  wayland-scanner,
+  wrapGAppsHook3,
+  cairo,
+  freetype,
+  gtk3,
+  gtk-layer-shell,
+  SDL2,
+  SDL2_ttf,
+  wayland,
+  wayland-protocols,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "flipclock-glass";
+  version = "1.0.1";
+
+  src = fetchFromGitHub {
+    owner = "leonewt0n";
+    repo = "flipclock";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-43ovm+n7IonYIBzoOZUIe+TmqFiyGN0PgSLEFu+b1AI=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    wayland-scanner
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    cairo
+    freetype
+    gtk3
+    gtk-layer-shell
+    SDL2
+    SDL2_ttf
+    wayland
+    wayland-protocols
+  ];
+
+  postInstall = ''
+    install -Dm644 ../dists/flipclock.kdl -t "$out/share/doc/flipclock-glass"
+    install -Dm644 ../dists/COPYING -t "$out/share/licenses/flipclock"
+  '';
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+    SDL_VIDEODRIVER=dummy "$out/bin/flipclock" -v | grep -Fx "${finalAttrs.version}"
+    test -s "$out/share/fonts/flipclock.ttf"
+    runHook postInstallCheck
+  '';
+
+  meta = {
+    description = "Flip clock with translucent cards and a Wayland layer-shell overlay";
+    homepage = "https://github.com/leonewt0n/flipclock";
+    license = with lib.licenses; [
+      asl20
+      gpl3Plus
+    ];
+    maintainers = [ lib.maintainers.leonewt0n ];
+    mainProgram = "flipclock";
+    platforms = lib.platforms.linux;
+  };
+})
