From: "Martin Trojer" <martin.trojer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] swaywardgreet: init at 26.12.0
Date: Tue, 29 Dec 2026 12:58:04 +0000
Message-ID: <608922.patch.8c44698ed4a5@nixpkgs.nixlore.dev>
In-Reply-To: <608922@nixpkgs.nixlore.dev>
References: <608922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608922/commits/8c44698ed4a5b61617daa85ee2423179ecdd2df9
X-GitHub-Login: martintrojer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (Gemini 4 Neon)
Assisted-by: pi (Claude Opus 5.6)
---
 pkgs/by-name/sw/swaywardgreet/package.nix | 112 ++++++++++++++++++++++
 1 file changed, 112 insertions(+)
 create mode 100644 pkgs/by-name/sw/swaywardgreet/package.nix

diff --git a/pkgs/by-name/sw/swaywardgreet/package.nix b/pkgs/by-name/sw/swaywardgreet/package.nix
new file mode 100644
index 000000000000..dcb52720f88b
--- /dev/null
+++ b/pkgs/by-name/sw/swaywardgreet/package.nix
@@ -0,0 +1,112 @@
+{
+  # core functions
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+
+  # nativeBuildInputs
+  installShellFiles,
+  pkg-config,
+  scdoc,
+
+  # buildInputs
+  cairo,
+  libGL,
+  libxkbcommon,
+  pango,
+  wayland,
+
+  # nativeCheckInputs
+  util-linux,
+
+  # nativeInstallCheckInputs
+  versionCheckHook,
+
+  # passthru
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "swaywardgreet";
+  version = "26.12.0";
+
+  src = fetchFromGitHub {
+    owner = "swayward-wm";
+    repo = "swaywardgreet";
+    tag = "swaywardgreet-v${finalAttrs.version}";
+    hash = "sha256-fo0bgQpcpf4QDQVze55LDvLQB2RxYWfYDBLmPLpSH8M=";
+  };
+
+  cargoHash = "sha256-JrdoEqlHYz0reYJRB5YLWLAFmsL0GMrfI76pnDb3SNg=";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    installShellFiles
+    pkg-config
+    scdoc
+  ];
+
+  buildInputs = [
+    cairo
+    libGL
+    libxkbcommon
+    pango
+    wayland
+  ];
+
+  nativeCheckInputs = [
+    # setsid
+    util-linux
+  ];
+
+  postInstall = ''
+    installShellCompletion --cmd swaywardgreet \
+      --bash <($out/bin/swaywardgreet completions bash) \
+      --fish <($out/bin/swaywardgreet completions fish) \
+      --zsh <($out/bin/swaywardgreet completions zsh)
+    scdoc < docs/swaywardgreet.1.scd > swaywardgreet.1
+    installManPage swaywardgreet.1
+    install -Dm755 contrib/swaywardgreet-session $out/libexec/swaywardgreet-session
+    substituteInPlace $out/libexec/swaywardgreet-session \
+      --replace-fail 'swaywardgreet "$@"' "$out/bin/swaywardgreet \"\$@\""
+    mkdir -p $out/share/doc/swaywardgreet
+    cp -r docs examples $out/share/doc/swaywardgreet/
+    install -m644 README.md LICENSE $out/share/doc/swaywardgreet/
+    for example in examples/config.kdl examples/shared-look.kdl; do
+      $out/bin/swaywardgreet validate -c "$example"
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
+      "swaywardgreet-v(.*)"
+    ];
+  };
+
+  meta = {
+    description = "Wayland greetd greeter for the swayward-wm family";
+    homepage = "https://github.com/swayward-wm/swaywardgreet";
+    changelog = "https://github.com/swayward-wm/swaywardgreet/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ martintrojer ];
+    mainProgram = "swaywardgreet";
+    platforms = lib.platforms.linux;
+  };
+})
