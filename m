From: "Maximilian Stock" <mxmlnstock@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ha-hoymiles-wifi: init at 0.6.2
Date: Sun, 27 Dec 2026 12:52:21 +0000
Message-ID: <608032.patch.a74b0e64fae4@nixpkgs.nixlore.dev>
In-Reply-To: <608032@nixpkgs.nixlore.dev>
References: <608032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608032/commits/a74b0e64fae44c2961c116aa0aa589213c330287
X-GitHub-Login: maximumstock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hoymiles_wifi/package.nix                 | 34 +++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/hoymiles_wifi/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/hoymiles_wifi/package.nix b/pkgs/servers/home-assistant/custom-components/hoymiles_wifi/package.nix
new file mode 100644
index 000000000000..7b952c8500de
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/hoymiles_wifi/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  fetchFromGitHub,
+  pytestCheckHook,
+  buildHomeAssistantComponent,
+  hoymiles-wifi,
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "suaveolent";
+  domain = "hoymiles_wifi";
+  version = "0.6.2";
+
+  src = fetchFromGitHub {
+    owner = "suaveolent";
+    repo = "ha-hoymiles-wifi";
+    tag = "v${version}";
+    hash = "sha256-kjHrOUL87ITK3XvX1/vhDlXl0yoK5GrHh6KiBHfJetM=";
+  };
+
+  dependencies = [ hoymiles-wifi ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  meta = {
+    changelog = "https://github.com/suaveolent/ha-hoymiles-wifi/releases/tag/${src.tag}";
+    description = "Home Assistant custom component for Hoymiles DTUs and the HMS-XXXXW-2T microinverters";
+    homepage = "https://github.com/suaveolent/ha-hoymiles-wifi";
+    maintainers = with lib.maintainers; [ maximumstock ];
+    license = lib.licenses.mit;
+  };
+}
