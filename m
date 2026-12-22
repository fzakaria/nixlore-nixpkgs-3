From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.bermuda: init at 0.8.7
Date: Tue, 22 Dec 2026 20:33:23 +0000
Message-ID: <606120.patch.22724e3a36fb@nixpkgs.nixlore.dev>
In-Reply-To: <606120@nixpkgs.nixlore.dev>
References: <606120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606120/commits/22724e3a36fbb3f76b203397f1e2c73c56afe916
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/bermuda/package.nix     | 45 +++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/bermuda/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/bermuda/package.nix b/pkgs/servers/home-assistant/custom-components/bermuda/package.nix
new file mode 100644
index 000000000000..570cc192ea4c
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/bermuda/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+  aiofiles,
+  home-assistant,
+  pytest-homeassistant-custom-component,
+  pytestCheckHook,
+}:
+
+buildHomeAssistantComponent (finalAttrs: {
+  owner = "agittins";
+  domain = "bermuda";
+  version = "0.8.7";
+
+  src = fetchFromGitHub {
+    inherit (finalAttrs) owner;
+    repo = finalAttrs.domain;
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-UY4Cd0yt7yAbsYHr+KsLUan3dJSv80hhEPRmoy+8nO4=";
+  };
+
+  postPatch = ''
+    substituteInPlace custom_components/bermuda/{const.py,manifest.json} \
+      --replace-fail '"0.0.0"' '"${finalAttrs.version}"'
+  '';
+
+  dependencies = [
+    aiofiles
+  ]
+  ++ home-assistant.getPackages "private_ble_device" home-assistant.python3Packages;
+
+  nativeCheckInputs = [
+    pytest-homeassistant-custom-component
+    pytestCheckHook
+  ];
+
+  meta = {
+    description = "Room-level Bluetooth Low Energy device tracking for Home Assistant";
+    homepage = "https://github.com/agittins/bermuda";
+    changelog = "https://github.com/agittins/bermuda/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
