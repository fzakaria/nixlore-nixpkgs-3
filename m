From: "Martin Trojer" <martin.trojer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swaywardgreet: init at 26.10.0-beta.2
Date: Tue, 29 Dec 2026 12:58:03 +0000
Message-ID: <608922.patch.fd62061dbd03@nixpkgs.nixlore.dev>
In-Reply-To: <608922@nixpkgs.nixlore.dev>
References: <608922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608922/commits/fd62061dbd037094efb47f71df1bd3f719e2c111
X-GitHub-Login: martintrojer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix           |  6 ++
 pkgs/by-name/sw/swaywardgreet/package.nix | 97 +++++++++++++++++++++++
 2 files changed, 103 insertions(+)
 create mode 100644 pkgs/by-name/sw/swaywardgreet/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index ba1c9b8ff973..8d7e433047cc 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -18786,6 +18786,12 @@
     githubId = 31626748;
     name = "Martin Ramm";
   };
+  martintrojer = {
+    email = "martin.trojer@gmail.com";
+    github = "martintrojer";
+    githubId = 1161940;
+    name = "Martin Trojer";
+  };
   marzipankaiser = {
     email = "nixos@gaisseml.de";
     github = "marzipankaiser";
diff --git a/pkgs/by-name/sw/swaywardgreet/package.nix b/pkgs/by-name/sw/swaywardgreet/package.nix
new file mode 100644
index 000000000000..324b3b62f30b
--- /dev/null
+++ b/pkgs/by-name/sw/swaywardgreet/package.nix
@@ -0,0 +1,97 @@
+{
+  lib,
+  cairo,
+  fetchFromGitHub,
+  installShellFiles,
+  libGL,
+  libxkbcommon,
+  nix-update-script,
+  pango,
+  pkg-config,
+  rustPlatform,
+  scdoc,
+  versionCheckHook,
+  wayland,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "swaywardgreet";
+  version = "26.10.0-beta.2";
+
+  src = fetchFromGitHub {
+    owner = "swayward-wm";
+    repo = "swaywardgreet";
+    tag = "swaywardgreet-v${finalAttrs.version}";
+    hash = "sha256-Zr3x3f1p5F38D3UzRcD7M72Qg6vgQncxjX3QYD6+ZBw=";
+  };
+
+  cargoHash = "sha256-k/G6dQh/NqqFzZ17+XIrO/HemGqrjwpHtnoSBw9NrI8=";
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
+  # Full test suite runs in upstream CI.
+  doCheck = false;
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
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ martintrojer ];
+    mainProgram = "swaywardgreet";
+    platforms = lib.platforms.linux;
+  };
+})
