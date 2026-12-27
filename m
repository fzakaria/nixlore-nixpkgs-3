From: "Abreu" <316380489+o-abreu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wfrc: init at 0.1.5
Date: Sun, 27 Dec 2026 19:49:42 +0000
Message-ID: <608192.patch.2ceacc64d13c@nixpkgs.nixlore.dev>
In-Reply-To: <608192@nixpkgs.nixlore.dev>
References: <608192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608192/commits/2ceacc64d13c31bb150e9b493642058a8dc2e426
X-GitHub-Login: o-abreu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wfrc is a bash script that wraps wf-recorder and wl-screenrec to make
screen recording on Wayland compositors easy: area selection via slurp,
audio capture via PulseAudio, notifications, automatic clipboard copy,
and toggle behaviour on re-invocation. Both backends are wrapped into
PATH so WFRC_RECORDER=wl-screenrec works out of the box.
---
 pkgs/by-name/wf/wfrc/package.nix | 74 ++++++++++++++++++++++++++++++++
 1 file changed, 74 insertions(+)
 create mode 100644 pkgs/by-name/wf/wfrc/package.nix

diff --git a/pkgs/by-name/wf/wfrc/package.nix b/pkgs/by-name/wf/wfrc/package.nix
new file mode 100644
index 000000000000..21b962ba0548
--- /dev/null
+++ b/pkgs/by-name/wf/wfrc/package.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  coreutils,
+  libnotify,
+  makeWrapper,
+  pulseaudio,
+  slurp,
+  wf-recorder,
+  wl-clipboard,
+  wl-screenrec,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "wfrc";
+  version = "0.1.5";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Vescrity";
+    repo = "wfrc";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-M9duZz3nPn6BuleMi0VlkSRAOYHXpq/uizAZvXVIsCI=";
+  };
+
+  dontBuild = true;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm0755 wfrc $out/bin/wfrc
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    wrapProgram $out/bin/wfrc \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          coreutils
+          libnotify
+          pulseaudio
+          slurp
+          wf-recorder
+          wl-clipboard
+          wl-screenrec
+        ]
+      }
+  '';
+
+  meta = {
+    description = "Simple Wayland screen recorder wrapper for wf-recorder and wl-screenrec";
+    longDescription = ''
+      A bash script to make screen recording with shortcuts easy. It uses
+      wf-recorder or wl-screenrec as the backend and therefore works on niri,
+      Hyprland and other wlroots-based Wayland compositors.
+
+      Running it once starts an area selection with slurp and begins the
+      recording; running it again stops the recording, copies the video to the
+      clipboard and shows a notification. Backends and behaviour are
+      configurable through environment variables (WFRC_RECORDER, WFRC_FOLDER,
+      WFRC_AUDIO_DEV).
+    '';
+    inherit (finalAttrs.src.meta) homepage;
+    changelog = "https://github.com/Vescrity/wfrc/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.lgpl21Only;
+    platforms = lib.platforms.linux;
+    mainProgram = "wfrc";
+    maintainers = with lib.maintainers; [ o_abreu ];
+  };
+})
