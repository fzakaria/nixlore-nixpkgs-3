From: "Martin Trojer" <martin.trojer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] swaywardlock: init at 26.10.0-beta.4
Date: Tue, 29 Dec 2026 13:00:03 +0000
Message-ID: <608923.patch.673b5ffb2b5a@nixpkgs.nixlore.dev>
In-Reply-To: <608923@nixpkgs.nixlore.dev>
References: <608923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608923/commits/673b5ffb2b5a5a90bb9b9aba448e12011043bafa
X-GitHub-Login: martintrojer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229130003.oGVrB2z_qoJQhXLawxN40MrCzLcbdyRO2RPgq67VjfY@z>

Assisted-by: pi (Gemini 4 Neon)
---
 pkgs/by-name/sw/swaywardlock/package.nix | 111 +++++++++++++++++++++++
 1 file changed, 111 insertions(+)
 create mode 100644 pkgs/by-name/sw/swaywardlock/package.nix

diff --git a/pkgs/by-name/sw/swaywardlock/package.nix b/pkgs/by-name/sw/swaywardlock/package.nix
new file mode 100644
index 000000000000..05dd316988c6
--- /dev/null
+++ b/pkgs/by-name/sw/swaywardlock/package.nix
@@ -0,0 +1,111 @@
+{
+  lib,
+  cairo,
+  fetchFromGitHub,
+  installShellFiles,
+  libGL,
+  libxkbcommon,
+  nix-update-script,
+  pam,
+  pango,
+  pkg-config,
+  python3,
+  rustPlatform,
+  scdoc,
+  versionCheckHook,
+  wayland,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "swaywardlock";
+  version = "26.10.0-beta.4";
+
+  src = fetchFromGitHub {
+    owner = "swayward-wm";
+    repo = "swaywardlock";
+    tag = "swaywardlock-v${finalAttrs.version}";
+    hash = "sha256-oyK0+EUW8kC6ZhRSehXWXPiFV/i23CWHTYCdUoT2OtM=";
+  };
+
+  cargoHash = "sha256-1zF/iPG+aCcNiyyfBRk24Q9WOIF/Mb+Blx97nc4GagI=";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  postPatch = ''
+    patchShebangs contrib/swaylock-to-kdl contrib/hyprlock-to-kdl
+  '';
+
+  nativeBuildInputs = [
+    installShellFiles
+    pkg-config
+    python3
+    scdoc
+  ];
+
+  buildInputs = [
+    cairo
+    libGL
+    libxkbcommon
+    pam
+    pango
+    python3
+    wayland
+  ];
+
+  # Keep the package on real PAM, never the test-auth feature.
+  buildNoDefaultFeatures = true;
+  buildFeatures = [ ];
+
+  # Full test suite runs in upstream CI.
+  doCheck = false;
+
+  postInstall = ''
+    installShellCompletion --cmd swaywardlock \
+      --bash <($out/bin/swaywardlock completions bash) \
+      --fish <($out/bin/swaywardlock completions fish) \
+      --zsh <($out/bin/swaywardlock completions zsh)
+    scdoc < docs/swaywardlock.1.scd > swaywardlock.1
+    installManPage swaywardlock.1
+    install -Dm755 contrib/swaylock-to-kdl $out/bin/swaywardlock-swaylock-to-kdl
+    install -Dm755 contrib/hyprlock-to-kdl $out/bin/swaywardlock-hyprlock-to-kdl
+    mkdir -p $out/share/doc/swaywardlock
+    cp -r docs examples pam $out/share/doc/swaywardlock/
+    install -m644 README.md LICENSE $out/share/doc/swaywardlock/
+    python3 contrib/check-doc-kdl $out/bin/swaywardlock
+    for example in examples/*.kdl; do
+      $out/bin/swaywardlock validate -c "$example"
+    done
+  '';
+
+  env.RUSTFLAGS = toString (
+    map (arg: "-C link-arg=" + arg) [
+      "-Wl,--push-state,--no-as-needed"
+      "-lEGL"
+      "-lwayland-client"
+      "-lwayland-egl"
+      "-Wl,--pop-state"
+    ]
+  );
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "-V";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "swaywardlock-v(.*)"
+    ];
+  };
+
+  meta = {
+    description = "Wayland screen locker for the swayward-wm family";
+    homepage = "https://github.com/swayward-wm/swaywardlock";
+    changelog = "https://github.com/swayward-wm/swaywardlock/releases/tag/swaywardlock-v${finalAttrs.version}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ martintrojer ];
+    mainProgram = "swaywardlock";
+    platforms = lib.platforms.linux;
+  };
+})
