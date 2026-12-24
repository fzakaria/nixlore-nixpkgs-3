From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cyst: init at 0.1.2
Date: Thu, 24 Dec 2026 00:51:25 +0000
Message-ID: <606721.patch.a4b84288b16c@nixpkgs.nixlore.dev>
In-Reply-To: <606721@nixpkgs.nixlore.dev>
References: <606721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606721/commits/a4b84288b16c6263363c5e824bd4db680aa089c1
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cy/cyst/package.nix | 36 ++++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/cy/cyst/package.nix

diff --git a/pkgs/by-name/cy/cyst/package.nix b/pkgs/by-name/cy/cyst/package.nix
new file mode 100644
index 000000000000..e3615e489784
--- /dev/null
+++ b/pkgs/by-name/cy/cyst/package.nix
@@ -0,0 +1,36 @@
+{
+  fetchFromGitHub,
+  lib,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "cyst";
+  version = "0.1.2";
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
