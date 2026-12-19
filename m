From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] octa-sine: init at 0.9.1
Date: Sat, 19 Dec 2026 21:44:10 +0000
Message-ID: <604812.patch.3c3aa0482962@nixpkgs.nixlore.dev>
In-Reply-To: <604812@nixpkgs.nixlore.dev>
References: <604812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604812/commits/3c3aa0482962c8a1eaa41491b28bea532eb4e96f
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/octa-sine/package.nix | 67 +++++++++++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/oc/octa-sine/package.nix

diff --git a/pkgs/by-name/oc/octa-sine/package.nix b/pkgs/by-name/oc/octa-sine/package.nix
new file mode 100644
index 000000000000..859462754414
--- /dev/null
+++ b/pkgs/by-name/oc/octa-sine/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  stdenv,
+  python3,
+  libxcb-wm,
+  libxkbcommon,
+  vulkan-loader,
+  libGL,
+  libx11,
+  libxcb,
+  libxcursor,
+  wayland,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "octa-sine";
+  version = "0.9.1";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "greatest-ape";
+    repo = "OctaSine";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Vr1L5B7dF0pJieE/Zww/T6XbZadWMK5Fdq66qRfQFF0=";
+  };
+
+  cargoHash = "sha256-I+iZxngM8o4BIzjpowjf8l2m6MSY/NSSOd4TcYFjrIc=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    python3
+  ];
+
+  buildInputs = [
+    libxcb-wm
+    libxkbcommon
+    vulkan-loader
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    libGL
+    libx11
+    libxcb
+    libxcursor
+    wayland
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Frequency modulation synthesizer plugin (VST2, CLAP). Runs on macOS, Windows and Linux";
+    homepage = "https://github.com/greatest-ape/OctaSine";
+    changelog = "https://github.com/greatest-ape/OctaSine/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ drupol ];
+    mainProgram = "octasine-cli";
+  };
+})
