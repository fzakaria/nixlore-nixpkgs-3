From: "Nima Kalantar" <nima.kalantar@focusrite.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] home-assistant-custom-components.hassette: init at 0.10.0
Date: Wed, 04 Nov 2026 00:25:44 +0000
Message-ID: <582923.patch.cc4276d44ea4@nixpkgs.nixlore.dev>
In-Reply-To: <582923@nixpkgs.nixlore.dev>
References: <582923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582923/commits/cc4276d44ea45d6c464842a3a201a45e7193f9bd
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261104002544.wi_oQkvXzqwJE8RvNm-nfN9d-bX3sRHz3vh5w6eLaI0@z>

Runs the upstream suite (294 tests, 99.4% coverage) against the in-tree
`pytest-homeassistant`.

Assisted-by: pi (deepseek-v4.1-flash)
---
 .../custom-components/hassette/package.nix    | 56 +++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/hassette/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/hassette/package.nix b/pkgs/servers/home-assistant/custom-components/hassette/package.nix
new file mode 100644
index 000000000000..b6c31e5ac3e6
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/hassette/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+  home-assistant,
+  hassette-client,
+  pytest-cov,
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
+  # the server and this integration release independently.
+  ignoreVersionRequirement = [ "hassette-client" ];
+
+  # Upstream's addopts carry a `--cov-fail-under=95` gate, so pytest-cov is
+  # needed as a check input. The repo-tooling tests want a git checkout.
+  nativeCheckInputs = [
+    home-assistant
+    pytest-cov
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
+    changelog = "https://github.com/NodeJSmith/hass-hassette/releases/tag/${finalAttrs.src.tag}";
+    description = "Integration that exposes a hassette instance's apps and devices to Home Assistant";
+    homepage = "https://github.com/NodeJSmith/hass-hassette";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ nimakalantar ];
+  };
+})
