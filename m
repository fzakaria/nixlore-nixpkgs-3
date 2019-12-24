From: "Oren Rozen" <countoren@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/18] add updateSettings drv which will union nix settings configurations into the a vscode settings file
Date: Tue, 24 Dec 2019 18:18:56 +0000
Message-ID: <76427.patch.a535e7a04ff1@nixpkgs.nixlore.dev>
In-Reply-To: <76427@nixpkgs.nixlore.dev>
References: <76427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76427/commits/a535e7a04ff11615f43a222ad496c6ffd39d176c
X-GitHub-Login: countoren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/vscode-extensions/updateSettings.nix | 33 +++++++++++++++++++
 .../vscode-extensions/updateSettingsTest.nix  |  6 ++++
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/misc/vscode-extensions/updateSettings.nix
 create mode 100644 pkgs/misc/vscode-extensions/updateSettingsTest.nix

diff --git a/pkgs/misc/vscode-extensions/updateSettings.nix b/pkgs/misc/vscode-extensions/updateSettings.nix
new file mode 100644
index 000000000000..e3b09582ffe3
--- /dev/null
+++ b/pkgs/misc/vscode-extensions/updateSettings.nix
@@ -0,0 +1,33 @@
+# Updates the vscode setting file base on a nix expression
+# should run from the workspace root.
+{ writeShellScriptBin
+, lib
+, jq
+}:
+##User Input
+{ settings      ? {}
+# if marked as true will create an empty json file if does not exists
+, createIfDoesNotExists ? true
+, vscodeSettingsFile ? .vscode/settings.json
+}:
+let
+  #VSCode Settings file
+  vscodeSettingsFileStr = toString vscodeSettingsFile;
+
+  updateVSCodeSettingsCmd = ''
+  (
+    echo 'updateSettings.nix: Updating ${vscodeSettingsFileStr}...' 
+    oldSettings=$(cat ${vscodeSettingsFileStr})
+    echo $oldSettings' ${builtins.toJSON settings}' | ${jq}/bin/jq -s add > ${vscodeSettingsFileStr}
+  )'';
+
+  createEmptySettingsCmd = ''mkdir -p .vscode && echo "{}" > ${vscodeSettingsFileStr}'';
+in 
+  writeShellScriptBin ''vscodeNixUpdate-${lib.removeSuffix ".json" (builtins.baseNameOf vscodeSettingsFileStr)}''
+  (lib.optionalString (settings != {}) 
+  (if createIfDoesNotExists then ''
+    [ ! -f "${vscodeSettingsFileStr}" ] && ${createEmptySettingsCmd}
+    ${updateVSCodeSettingsCmd}
+  ''
+  else ''[ -f "${vscodeSettingsFileStr}" ] && ${updateVSCodeSettingsCmd}''
+  ))
diff --git a/pkgs/misc/vscode-extensions/updateSettingsTest.nix b/pkgs/misc/vscode-extensions/updateSettingsTest.nix
new file mode 100644
index 000000000000..097b9cad1661
--- /dev/null
+++ b/pkgs/misc/vscode-extensions/updateSettingsTest.nix
@@ -0,0 +1,6 @@
+with import <nixpkgs>{};
+callPackage (import ./updateSettings.nix) {} {
+  settings = {
+    a = "fdsdf";
+  };
+}
