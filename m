From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cyst: init at 0.1.2
Date: Thu, 24 Dec 2026 00:51:25 +0000
Message-ID: <606721.patch.e8a487d5ba06@nixpkgs.nixlore.dev>
In-Reply-To: <606721@nixpkgs.nixlore.dev>
References: <606721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606721/commits/e8a487d5ba069b2b2c9396aca8a16a08141aec16
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cy/cyst/package.nix | 45 ++++++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/cy/cyst/package.nix

diff --git a/pkgs/by-name/cy/cyst/package.nix b/pkgs/by-name/cy/cyst/package.nix
new file mode 100644
index 000000000000..c4b0456395dc
--- /dev/null
+++ b/pkgs/by-name/cy/cyst/package.nix
@@ -0,0 +1,45 @@
+{
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+  rustPlatform,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "cyst";
+  version = "0.1.2";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "SquirrelJetpack";
+    repo = "cyst";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-/DM3/JwUmoR/Kj/U8RA8Gk1c/uV+kwjkw8OlFVROzM8=";
+  };
+
+  cargoHash = "sha256-kWD/P76uBsrjk1hMzbdaxnE7Hv8yWY3hVIBuBR7nOAg=";
+
+  checkFlags = [
+    # tries to render the TUI and fails
+    "--skip=tui_smoke_renders_units_footer_and_exits_cleanly"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://github.com/Squirreljetpack/cyst";
+    description = "systemd TUI and CLI";
+    license = lib.licenses.agpl3Only;
+    platforms = [
+      "aarch64-linux"
+      "x86_64-linux"
+    ];
+    maintainers = with lib.maintainers; [ poz ];
+    mainProgram = "cyst";
+  };
+})
