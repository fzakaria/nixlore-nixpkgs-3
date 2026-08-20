From: "vMohammad24" <git@vmohammad.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] framr: init at 0.18.2
Date: Thu, 20 Aug 2026 18:53:21 +0000
Message-ID: <554784.patch.fda107b03585@nixpkgs.nixlore.dev>
In-Reply-To: <554784@nixpkgs.nixlore.dev>
References: <554784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554784/commits/fda107b03585ea7edc2faf27fbf642388afb7011
X-GitHub-Login: vMohammad24
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/framr/package.nix | 93 +++++++++++++++++++++++++++++++
 1 file changed, 93 insertions(+)
 create mode 100644 pkgs/by-name/fr/framr/package.nix

diff --git a/pkgs/by-name/fr/framr/package.nix b/pkgs/by-name/fr/framr/package.nix
new file mode 100644
index 000000000000..752916961f91
--- /dev/null
+++ b/pkgs/by-name/fr/framr/package.nix
@@ -0,0 +1,93 @@
+{
+  lib,
+  stdenv,
+  testers,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  installShellFiles,
+  nix-update-script,
+  dbus,
+  wayland,
+  libxkbcommon,
+  cairo,
+  pango,
+  libxcursor,
+  mesa,
+  libgbm,
+  libdrm,
+  libva-minimal,
+  ffmpeg-headless,
+  alsa-lib,
+  pipewire,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "framr";
+  version = "0.18.2";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "vMohammad24";
+    repo = "framr";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-B6kr+9DRbQPkqP7KJ+7iMXrNsToV5noTZP5ZzU/34b4=";
+  };
+
+  cargoHash = "sha256-7wGe0qGszP8G7OLFFjP3mp8m8p0oB7YNJcPccW53hCI=";
+
+  nativeBuildInputs = [
+    pkg-config
+    rustPlatform.bindgenHook
+    installShellFiles
+  ];
+
+  buildInputs = [
+    alsa-lib
+    cairo
+    dbus
+    ffmpeg-headless
+    libdrm
+    libgbm
+    libva-minimal
+    libxcursor
+    libxkbcommon
+    mesa
+    pango
+    pipewire
+    wayland
+  ];
+
+  postInstall = ''
+    install -Dm644 assets/framr-handler.desktop \
+      $out/share/applications/framr-handler.desktop
+  ''
+  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+
+    installShellCompletion --cmd framr \
+      --bash <($out/bin/framr completions bash) \
+      --zsh <($out/bin/framr completions zsh) \
+      --fish <($out/bin/framr completions fish)
+
+    $out/bin/framr man man-pages
+    installManPage man-pages/*.1
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+      version = "v${finalAttrs.version}";
+    };
+  };
+
+  meta = {
+    description = "Wayland screenshot, annotation and screen recording tool with ShareX-compatible uploads";
+    homepage = "https://github.com/vMohammad24/framr";
+    changelog = "https://github.com/vMohammad24/framr/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ vmohammad ];
+    mainProgram = "framr";
+    platforms = lib.platforms.linux;
+  };
+})
