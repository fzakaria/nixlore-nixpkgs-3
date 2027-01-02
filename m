From: "Muntasir Mahmud" <muntasir.joypurhat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] dux-music: init at 0.2.0
Date: Sat, 02 Jan 2027 12:25:31 +0000
Message-ID: <610529.patch.64f79b8a76bb@nixpkgs.nixlore.dev>
In-Reply-To: <610529@nixpkgs.nixlore.dev>
References: <610529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610529/commits/64f79b8a76bb6ec8af8bbdb47885b97ba49a1a7b
X-GitHub-Login: MuntasirSZN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Muntasir Mahmud <muntasir.joypurhat@gmail.com>
---
 pkgs/by-name/du/dux-music/package.nix | 107 ++++++++++++++++++++++++++
 1 file changed, 107 insertions(+)
 create mode 100644 pkgs/by-name/du/dux-music/package.nix

diff --git a/pkgs/by-name/du/dux-music/package.nix b/pkgs/by-name/du/dux-music/package.nix
new file mode 100644
index 000000000000..3f8dc6c4c3cd
--- /dev/null
+++ b/pkgs/by-name/du/dux-music/package.nix
@@ -0,0 +1,107 @@
+{
+  lib,
+  stdenv,
+  buildGo127Module,
+  cast-helper,
+  dux-qt-runtime,
+  fetchFromGitHub,
+  installShellFiles,
+  makeWrapper,
+  nix-update-script,
+  deno,
+  ffmpeg-headless,
+  mpv,
+  pipewire,
+  qt6,
+  wireplumber,
+  xdg-utils,
+  yt-dlp,
+  withCast ? true,
+}:
+
+buildGo127Module (finalAttrs: {
+  pname = "dux-music";
+  version = "0.2.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "duxlabs-dev";
+    repo = "dux-music";
+    tag = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-SVQ4pVlGtZZD8xsuNJaK4KU/+4rKFyLRBNuRJGU2KeQ=";
+  };
+
+  modRoot = "core";
+  vendorHash = "sha256-AdVx7NuabRZb17uH2CdEGXjlBk4rsjMTh0hCDAMxxPc=";
+
+  subPackages = [ "cmd/dmusic" ];
+
+  tags = [ "withshell" ];
+
+  postPatch = ''
+    make -C core QTRUNTIME=0 sync-shell
+  '';
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.Version=${finalAttrs.version}"
+  ];
+
+  nativeBuildInputs = [
+    installShellFiles
+    makeWrapper
+  ];
+
+  postInstall = ''
+    ${dux-qt-runtime.wrapDuxApp {
+      program = "dmusic";
+      extraQtPackages = [ qt6.qtimageformats ];
+      extraArgs = ''
+        --prefix PATH : ${
+          lib.makeBinPath (
+            [
+              deno
+              ffmpeg-headless
+              mpv
+              pipewire
+              wireplumber
+              xdg-utils
+              yt-dlp
+            ]
+            ++ lib.optional withCast cast-helper
+          )
+        }
+      '';
+    }}
+
+    install -Dm644 $src/assets/dev.duxlabs.music.desktop \
+      $out/share/applications/dev.duxlabs.music.desktop
+    substituteInPlace $out/share/applications/dev.duxlabs.music.desktop \
+      --replace-fail 'Exec=dmusic ' "Exec=$out/bin/dmusic "
+    install -Dm644 $src/assets/dev.duxlabs.music.svg \
+      $out/share/icons/hicolor/scalable/apps/dev.duxlabs.music.svg
+    install -Dm644 $src/assets/dev.duxlabs.music.metainfo.xml \
+      $out/share/metainfo/dev.duxlabs.music.metainfo.xml
+  ''
+  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd dmusic \
+      --bash <($out/bin/dmusic completion bash) \
+      --fish <($out/bin/dmusic completion fish) \
+      --zsh <($out/bin/dmusic completion zsh)
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Music player for local files, Subsonic, Jellyfin and YouTube Music";
+    homepage = "https://github.com/duxlabs-dev/dux-music";
+    changelog = "https://github.com/duxlabs-dev/dux-music/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    teams = [ lib.teams.duxlabs ];
+    mainProgram = "dmusic";
+    platforms = lib.platforms.linux;
+  };
+})
