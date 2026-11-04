From: "Nima Kalantar" <nima.kalantar@focusrite.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] home-assistant-custom-components.hassette: init at 0.10.0
Date: Wed, 04 Nov 2026 00:25:44 +0000
Message-ID: <582923.patch.8dc565fe8df3@nixpkgs.nixlore.dev>
In-Reply-To: <582923@nixpkgs.nixlore.dev>
References: <582923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582923/commits/8dc565fe8df3dd8d4a8d45914f70baed0393fdf0
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (deepseek-v4.1-flash)
---
 .../custom-components/hassette/package.nix    | 58 +++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/hassette/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/hassette/package.nix b/pkgs/servers/home-assistant/custom-components/hassette/package.nix
new file mode 100644
index 000000000000..9c949f85231d
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/hassette/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+  home-assistant,
+  hassette-client,
+  pytest-cov-stub,
+  pytest-freezer,
+  pytest-homeassistant,
+  pytestCheckHook,
+}:
+
+buildHomeAssistantComponent (finalAttrs: {
+  owner = "NodeJSmith";
+  domain = "hassette";
+  version = "0.10.0";
+
+  src = fetchFromGitHub {
+    inherit (finalAttrs) owner;
+    repo = "hass-hassette";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Rk2WpP2QIvA1bgJero0H8pafFzLuxq5Yd3Pgj/0PbAs=";
+  };
+
+  dependencies = [ hassette-client ];
+
+  # The manifest pins the client release the integration was built against, but
+  # the integration and client release independently, and the newer client
+  # passes the full suite.
+  ignoreVersionRequirement = [ "hassette-client" ];
+
+  # Upstream's addopts pass coverage flags and a coverage gate; pytest-cov-stub
+  # accepts them without measuring coverage. The repo-tooling tests want a git
+  # checkout.
+  nativeCheckInputs = [
+    home-assistant
+    pytest-cov-stub
+    pytest-freezer
+    pytest-homeassistant
+    pytestCheckHook
+  ];
+
+  disabledTestPaths = [ "tests/tools" ];
+
+  disabledTests = [
+    # Upstream asserts the manifest pin equals the installed client, but nixpkgs
+    # ignores that pin and ships a newer hassette-client.
+    "test_tested_client_is_the_one_users_install"
+  ];
+
+  meta = {
+    changelog = "https://github.com/NodeJSmith/hass-hassette/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    description = "Integration that exposes a hassette instance's apps and devices to Home Assistant";
+    homepage = "https://github.com/NodeJSmith/hass-hassette";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ nimakalantar ];
+  };
+})
