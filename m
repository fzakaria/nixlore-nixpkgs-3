From: "Shahar \"Dawn\" Or" <mightyiampresence@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] conveyorbelt: init at 1.2.1
Date: Fri, 04 Dec 2026 12:55:05 +0000
Message-ID: <597489.patch.de4aa6c2a0a6@nixpkgs.nixlore.dev>
In-Reply-To: <597489@nixpkgs.nixlore.dev>
References: <597489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597489/commits/de4aa6c2a0a692924e89ba4e60b4dc3512c7d079
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/conveyorbelt/package.nix | 69 ++++++++++++++++++++++++
 1 file changed, 69 insertions(+)
 create mode 100644 pkgs/by-name/co/conveyorbelt/package.nix

diff --git a/pkgs/by-name/co/conveyorbelt/package.nix b/pkgs/by-name/co/conveyorbelt/package.nix
new file mode 100644
index 000000000000..94e68ed15867
--- /dev/null
+++ b/pkgs/by-name/co/conveyorbelt/package.nix
@@ -0,0 +1,69 @@
+{
+  bash,
+  brave,
+  coreutils,
+  dbus,
+  fetchFromGitHub,
+  lib,
+  libgit2,
+  makeFontsConf,
+  nix-update-script,
+  nushell,
+  pkg-config,
+  rustPlatform,
+  stdenv,
+  westonLite,
+  writableTmpDirAsHomeHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "conveyorbelt";
+  version = "1.2.1";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "molybdenumsoftware";
+    repo = "conveyorbelt";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-F/A/ukzm0PX+VEQlD8aGKFpnvD8RonBkhit9TT/nSF0=";
+  };
+
+  cargoHash = "sha256-gw3PXXthr3W3PD9F5ALZmluBPTGrH2mn2woicNAj8EU=";
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ libgit2 ];
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
+
+  # these are all for tests and they don't end up in the runtime closure
+  env = {
+    # seems to be the only chromium available for darwin
+    CHROMIUM_EXE = lib.getExe brave;
+    LN_EXE = lib.getExe' coreutils "ln";
+    NU_EXE = lib.getExe nushell;
+    UNLINK_EXE = lib.getExe' coreutils "unlink";
+    _BASH_EXE = lib.getExe bash;
+    _FONTCONFIG_FILE = makeFontsConf { fontDirectories = [ ]; };
+  }
+  // lib.optionalAttrs stdenv.hostPlatform.isLinux {
+    DBUS_DAEMON_EXE = lib.getExe' dbus "dbus-daemon";
+    DBUS_SESSION_CONFIG_FILE = "${dbus}/share/dbus-1/session.conf";
+    WESTON_EXE = lib.getExe westonLite;
+  };
+
+  dontStrip = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Static server & watch➜exec➜reloader for web dev; stack-agnostic; hand coded 🦀";
+    homepage = "https://github.com/molybdenumsoftware/conveyorbelt";
+    license = lib.licenses.mit;
+    mainProgram = "conveyorbelt";
+    maintainers = with lib.maintainers; [
+      brainrape
+      mightyiam
+      shivaraj-bh
+    ];
+    platforms = with lib.platforms; linux ++ darwin;
+  };
+})
