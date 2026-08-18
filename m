From: "jim-ww" <jim.w2610@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kage: init at 0.20.0
Date: Tue, 18 Aug 2026 21:45:18 +0000
Message-ID: <554077.patch.a070be435a47@nixpkgs.nixlore.dev>
In-Reply-To: <554077@nixpkgs.nixlore.dev>
References: <554077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554077/commits/a070be435a4722b5d24a4db4852f888358d6e597
X-GitHub-Login: jim-ww
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ka/kage/package.nix | 95 ++++++++++++++++++++++++++++++++
 1 file changed, 95 insertions(+)
 create mode 100644 pkgs/by-name/ka/kage/package.nix

diff --git a/pkgs/by-name/ka/kage/package.nix b/pkgs/by-name/ka/kage/package.nix
new file mode 100644
index 000000000000..6ec3fa562baf
--- /dev/null
+++ b/pkgs/by-name/ka/kage/package.nix
@@ -0,0 +1,95 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  pkg-config,
+  makeWrapper,
+  makeDesktopItem,
+  copyDesktopItems,
+  alsa-lib,
+  libnotify,
+  wl-clipboard,
+  xclip,
+  wf-recorder,
+  ffmpeg,
+  pipewire,
+  libpulseaudio,
+  mpv,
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
+  subPackages = [
+    "."
+  ];
+
+  __structuredAttrs = true;
+
+  env.CGO_ENABLED = 1;
+
+  ldflags = [
+    "-X github.com/jim-ww/kage/version.Version=${finalAttrs.version}"
+  ];
+
+  doCheck = false;
+
+  buildInputs = [
+    alsa-lib
+  ];
+  nativeBuildInputs = [
+    makeWrapper
+    pkg-config
+    copyDesktopItems
+  ];
+
+  desktopItems = [ desktopItem ];
+
+  # miniaudio dlopens libpulse when available and falls back to ALSA
+  postFixup = ''
+    patchelf --add-rpath ${libpulseaudio}/lib $out/bin/kage
+    wrapProgram $out/bin/kage --prefix PATH : ${
+      lib.makeBinPath [
+        libnotify
+        wl-clipboard
+        xclip
+        wf-recorder
+        mpv
+        ffmpeg
+        pipewire
+      ]
+    }
+  '';
+
+  meta = {
+    description = "Terminal XMPP client with E2E encryption and voice calls";
+    homepage = "https://github.com/jim-ww/kage";
+    license = lib.licenses.gpl3Only;
+    maintainers = [ lib.maintainers.jim-ww ];
+    mainProgram = "kage";
+  };
+})
