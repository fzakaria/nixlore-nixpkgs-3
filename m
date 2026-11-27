From: "jaredmontoya" <49511278+jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shurectl: init at 2.21.2
Date: Fri, 27 Nov 2026 10:03:58 +0000
Message-ID: <594048.patch.55ecd346512b@nixpkgs.nixlore.dev>
In-Reply-To: <594048@nixpkgs.nixlore.dev>
References: <594048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594048/commits/55ecd346512b78f6a83b9472fe82f113f7667281
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Humblemonk/shurectl/releases/tag/v2.21.2

Assisted-by: pi (OpenAI GPT-6.3-astra)
---
 pkgs/by-name/sh/shurectl/package.nix | 65 ++++++++++++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/sh/shurectl/package.nix

diff --git a/pkgs/by-name/sh/shurectl/package.nix b/pkgs/by-name/sh/shurectl/package.nix
new file mode 100644
index 000000000000..106af7b8eb39
--- /dev/null
+++ b/pkgs/by-name/sh/shurectl/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  stdenv,
+  alsa-lib,
+  udev,
+  testers,
+  nix-update-script,
+  writableTmpDirAsHomeHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "shurectl";
+  version = "2.21.2";
+
+  src = fetchFromGitHub {
+    owner = "Humblemonk";
+    repo = "shurectl";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-KxVPK5ffjRCk2S1f0TIgCluNbBIXGlwc4Jcn/HwKOrY=";
+  };
+
+  cargoHash = "sha256-jnosZEMHUl+YqWQCc1wJVUXmxpqWKvG4dtrkvkkSqT4=";
+
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ pkg-config ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    alsa-lib
+    udev
+  ];
+
+  # The mock-device integration tests need a feature not enabled in release builds.
+  checkFeatures = [ "qa" ];
+
+  checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+    # The test assumes mock writes complete within a fixed wall-clock window.
+    "--skip=tests::a_write_pushes_the_next_live_poll_back"
+  ];
+
+  # The PTY smoke test uses HOME as the child process's working directory.
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
+
+  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
+    install -Dm644 62-shure.rules "$out/lib/udev/rules.d/62-shure.rules"
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.version = testers.testVersion { package = finalAttrs.finalPackage; };
+  };
+
+  meta = {
+    description = "Terminal UI for configuring Shure USB audio interfaces and microphones";
+    homepage = "https://github.com/Humblemonk/shurectl";
+    changelog = "https://github.com/Humblemonk/shurectl/blob/${finalAttrs.src.tag}/doc/CHANGELOG.md";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ jaredmontoya ];
+    mainProgram = "shurectl";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
