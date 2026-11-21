From: "Marcos Kanagawa" <marcos@kanagawa.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] python3Packages.raydriver: init at 1.3.2
Date: Sat, 21 Nov 2026 12:31:26 +0000
Message-ID: <591265.patch.354eca10df19@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/354eca10df1942399dea1aeb750b63decb3f8b2a
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
Assisted-by: Claude Code (claude-opus-5-6)
---
 .../python-modules/raydriver/default.nix      | 77 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 79 insertions(+)
 create mode 100644 pkgs/development/python-modules/raydriver/default.nix

diff --git a/pkgs/development/python-modules/raydriver/default.nix b/pkgs/development/python-modules/raydriver/default.nix
new file mode 100644
index 000000000000..4927d1866448
--- /dev/null
+++ b/pkgs/development/python-modules/raydriver/default.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pyprojectVersionPatchHook,
+  rustPlatform,
+  zeroconf,
+  pytest-asyncio,
+  pytest-timeout,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "raydriver";
+  version = "1.3.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "barebaric";
+    repo = "raydriver";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-PpKh8wVH0aX/gHhqNatBGVQd85nhXuttVK7OyzAWppI=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-VBRw3FzKcZhCLJ55N9cr7sH5Odwbo6mit/hsOJr78go=";
+  };
+
+  nativeBuildInputs = [
+    rustPlatform.cargoSetupHook
+    rustPlatform.maturinBuildHook
+    pyprojectVersionPatchHook
+  ];
+
+  dependencies = [ zeroconf ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytest-timeout
+    pytestCheckHook
+  ];
+
+  # Serial port enumeration panics in the sandbox, which has no
+  # /sys/class/tty; the daemon lists the ports in its replies, so its
+  # round-trip tests fail the same way.
+  disabledTests = [
+    "test_add_device_creates_config"
+    "test_add_device_preserves_config_and_upserts"
+    "test_amain_daemon_add_remove"
+    "test_amain_daemon_status_without_service"
+    "test_amain_scan_runs_without_log_file"
+    "test_connection"
+    "test_device_list_includes_configured"
+    "test_info_daemon"
+    "test_info_serial_missing"
+    "test_list_configured"
+    "test_remove_device"
+    "test_returns_a_list_of_dicts"
+    "test_scan_json"
+    "test_tls_roundtrip"
+    "test_token_auth_roundtrip"
+    "test_usb_fields_are_consistent"
+    "test_welcome_and_device_list"
+  ];
+
+  pythonImportsCheck = [ "raydriver" ];
+
+  meta = {
+    description = "Rust-native machine drivers for Rayforge, with Python bindings";
+    homepage = "https://github.com/barebaric/raydriver";
+    changelog = "https://github.com/barebaric/raydriver/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    mainProgram = "raydriver";
+    maintainers = with lib.maintainers; [ kanagawamarcos ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5c34845ec436..9d0d2e7f7884 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18374,6 +18374,8 @@ self: super: with self; {
 
   ray = callPackage ../development/python-modules/ray { };
 
+  raydriver = callPackage ../development/python-modules/raydriver { };
+
   raygeo = callPackage ../development/python-modules/raygeo { };
 
   raylib = callPackage ../development/python-modules/raylib { inherit (pkgs) raylib; };
