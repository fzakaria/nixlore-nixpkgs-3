From: "Nima Kalantar" <nima.kalantar@focusrite.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] home-assistant-custom-components.solar_illuminance: init at 6.1.0
Date: Sun, 20 Dec 2026 17:46:48 +0000
Message-ID: <605141.patch.adef0eb4b04a@nixpkgs.nixlore.dev>
In-Reply-To: <605141@nixpkgs.nixlore.dev>
References: <605141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605141/commits/adef0eb4b04a964f814952b4e629aaf5569a3896
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Illuminance integration was declared obsolete upstream; its replacement is
Solar Illuminance, a fork renamed to a new domain (`solar_illuminance`) so the
two can be installed side by side.

Runs the upstream suite (78 tests). The entity-registry snapshot test is
disabled: its snapshot predates HA 2026.12's `compat_name` field.

Assisted-by: pi (deepseek-v4.1-flash)
---
 .../solar_illuminance/package.nix             | 44 +++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/solar_illuminance/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/solar_illuminance/package.nix b/pkgs/servers/home-assistant/custom-components/solar_illuminance/package.nix
new file mode 100644
index 000000000000..27c5806f43c1
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/solar_illuminance/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+  pytest-asyncio,
+  pytest-freezer,
+  pytest-homeassistant-custom-component,
+  pytestCheckHook,
+  syrupy,
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "sibartlett";
+  domain = "solar_illuminance";
+  version = "6.1.0";
+
+  src = fetchFromGitHub {
+    inherit owner;
+    repo = "ha-solar-illuminance";
+    tag = "v${version}";
+    hash = "sha256-ZKQTEI9lrds8i+m7e6AaAZJo66XH4To39vFH/lbv9tA=";
+  };
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytest-freezer
+    pytest-homeassistant-custom-component
+    pytestCheckHook
+    syrupy
+  ];
+
+  disabledTestPaths = [
+    # The snapshot predates HA 2026.12's `compat_name` entity registry field.
+    "tests/test_entities.py::test_entities"
+  ];
+
+  meta = {
+    changelog = "https://github.com/sibartlett/ha-solar-illuminance/releases/tag/v${version}";
+    description = "Estimate outdoor illuminance from the sun position and weather";
+    homepage = "https://github.com/sibartlett/ha-solar-illuminance";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ nimakalantar ];
+  };
+}
