From: "Shahar \"Dawn\" Or" <mightyiampresence@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] conveyorbelt: init at TODO
Date: Fri, 04 Dec 2026 12:55:05 +0000
Message-ID: <597489.patch.7b64b4e0eb6c@nixpkgs.nixlore.dev>
In-Reply-To: <597489@nixpkgs.nixlore.dev>
References: <597489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597489/commits/7b64b4e0eb6c8c1220140967a68f6b2dea4788e7
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/conveyorbelt/package.nix | 62 ++++++++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/co/conveyorbelt/package.nix

diff --git a/pkgs/by-name/co/conveyorbelt/package.nix b/pkgs/by-name/co/conveyorbelt/package.nix
new file mode 100644
index 000000000000..36bc43051204
--- /dev/null
+++ b/pkgs/by-name/co/conveyorbelt/package.nix
@@ -0,0 +1,62 @@
+{
+  bash,
+  coreutils,
+  dbus,
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+  nushell,
+  rustPlatform,
+  ungoogled-chromium,
+  westonLite,
+  writableTmpDirAsHomeHook,
+  pkg-config,
+  libgit2,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "conveyorbelt";
+  version = "0.0.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "molybdenumsoftware";
+    repo = "conveyorbelt";
+    rev = "443bf88198096eda6753dc55cb559e1c9687f3d1";
+    hash = "sha256-NLgsyNm0w3MqE5JNRiZP2WCxYjzyUuZQ/wCEfmh4jXw=";
+  };
+
+  cargoHash = "sha256-/+v5wSjp5vuz8RmUMhw6G2qmxkxtAs3Nl9rEYe76Is8=";
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ libgit2 ];
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
+
+  # these are all for tests and they don't end up in the runtime closure
+  env = {
+    CHROMIUM_BIN_PATH = "${ungoogled-chromium}/bin";
+    DBUS_DAEMON_EXE = lib.getExe' dbus "dbus-daemon";
+    DBUS_SESSION_CONFIG_FILE = "${dbus}/share/dbus-1/session.conf";
+    LN_EXE = lib.getExe' coreutils "ln";
+    NU_EXE = lib.getExe nushell;
+    UNLINK_EXE = lib.getExe' coreutils "unlink";
+    WESTON_EXE = lib.getExe westonLite;
+    _BASH_EXE = lib.getExe bash;
+  };
+
+  dontStrip = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Web dev workflow; stack-agnostic, hand-coded 🦀";
+    homepage = "https://github.com/molybdenumsoftware/conveyorbelt";
+    license = lib.licenses.mit;
+    mainProgram = "conveyorbelt";
+    maintainers = with lib.maintainers; [
+      brainrape
+      mightyiam
+      shivaraj-bh
+    ];
+  };
+})
