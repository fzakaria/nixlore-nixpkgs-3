From: "jim-ww" <jim.w2610@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kage: init at 0.20.0
Date: Tue, 18 Aug 2026 21:45:18 +0000
Message-ID: <554077.patch.bad09fc7c979@nixpkgs.nixlore.dev>
In-Reply-To: <554077@nixpkgs.nixlore.dev>
References: <554077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554077/commits/bad09fc7c97962142350a7c9839e399c663f1061
X-GitHub-Login: jim-ww
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ka/kage/package.nix | 128 +++++++++++++++++++++++++++++++
 1 file changed, 128 insertions(+)
 create mode 100644 pkgs/by-name/ka/kage/package.nix

diff --git a/pkgs/by-name/ka/kage/package.nix b/pkgs/by-name/ka/kage/package.nix
new file mode 100644
index 000000000000..bc571aa84096
--- /dev/null
+++ b/pkgs/by-name/ka/kage/package.nix
@@ -0,0 +1,128 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  makeDesktopItem,
+
+  # buildInputs
+  alsa-lib,
+
+  # nativeBuildInputs
+  copyDesktopItems,
+  makeWrapper,
+  pkg-config,
+
+  # nativeCheckInputs
+  gnupg,
+
+  # nativeInstallCheckInputs
+  versionCheckHook,
+
+  # postFixup
+  ffmpeg,
+  libnotify,
+  libpulseaudio,
+  mpv,
+  pipewire,
+  wf-recorder,
+  wl-clipboard,
+  xclip,
+}:
+
+let
+  desktopItem = makeDesktopItem {
+    name = "kage";
+    desktopName = "Kage";
+    comment = "TUI XMPP client";
+    exec = "kage";
+    terminal = true;
+    categories = [
+      "Network"
+      "Chat"
+      "InstantMessaging"
+    ];
+  };
+in
+buildGoModule (finalAttrs: {
+  pname = "kage";
+  version = "0.20.0";
+
+  src = fetchFromGitHub {
+    owner = "jim-ww";
+    repo = "kage";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-TPgKI/968IrwSSOOUSDgAX5JqS1G2LACItokXNdqiz4=";
+  };
+
+  vendorHash = "sha256-XZIz+lE2/2RlZ9L3ekjJb35RhXfxXyqezKvGuk74tMQ=";
+
+  # dev and go:generate tools, not meant to be installed
+  excludedPackages = [
+    "devtest"
+    "icon/gen"
+    "ui/keyname/gen"
+  ];
+
+  __structuredAttrs = true;
+
+  ldflags = [
+    "-X github.com/jim-ww/kage/version.Version=${finalAttrs.version}"
+  ];
+
+  buildInputs = [
+    alsa-lib
+  ];
+
+  nativeBuildInputs = [
+    copyDesktopItems
+    makeWrapper
+    pkg-config
+  ];
+
+  nativeCheckInputs = [
+    gnupg
+  ];
+
+  checkFlags =
+    let
+      skippedTests = [
+        # needs a non-loopback network interface to gather ICE candidates
+        "TestDataChannelCarriesAFile"
+        # walks the source tree and trips over the vendor directory
+        "TestDOAPCoversCode"
+      ];
+    in
+    [ "-skip=^(${lib.concatStringsSep "|" skippedTests})$" ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+  desktopItems = [ desktopItem ];
+
+  # miniaudio dlopens libpulse when available and falls back to ALSA
+  postFixup = ''
+    patchelf --add-rpath ${libpulseaudio}/lib $out/bin/kage
+    wrapProgram $out/bin/kage --prefix PATH : ${
+      lib.makeBinPath [
+        ffmpeg
+        libnotify
+        mpv
+        pipewire
+        wf-recorder
+        wl-clipboard
+        xclip
+      ]
+    }
+  '';
+
+  meta = {
+    description = "Terminal XMPP client with E2E encryption and voice calls";
+    homepage = "https://github.com/jim-ww/kage";
+    changelog = "https://github.com/jim-ww/kage/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ jim-ww ];
+    mainProgram = "kage";
+  };
+})
