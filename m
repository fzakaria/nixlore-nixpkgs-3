From: "Oren Rozen" <countoren@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/18] change vscodeSettingsFile parameter type from path to string
Date: Tue, 24 Dec 2019 18:18:59 +0000
Message-ID: <76427.patch.7e929f54378e@nixpkgs.nixlore.dev>
In-Reply-To: <76427@nixpkgs.nixlore.dev>
References: <76427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76427/commits/7e929f54378e68374a6962773fbbd3fc3c8d6e33
X-GitHub-Login: countoren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/vscode-extensions/updateSettings.nix | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/pkgs/misc/vscode-extensions/updateSettings.nix b/pkgs/misc/vscode-extensions/updateSettings.nix
index e3b09582ffe3..7f4a817e5e8b 100644
--- a/pkgs/misc/vscode-extensions/updateSettings.nix
+++ b/pkgs/misc/vscode-extensions/updateSettings.nix
@@ -8,26 +8,25 @@
 { settings      ? {}
 # if marked as true will create an empty json file if does not exists
 , createIfDoesNotExists ? true
-, vscodeSettingsFile ? .vscode/settings.json
+, vscodeSettingsFile ? ".vscode/settings.json"
 }:
 let
-  #VSCode Settings file
-  vscodeSettingsFileStr = toString vscodeSettingsFile;
 
   updateVSCodeSettingsCmd = ''
   (
-    echo 'updateSettings.nix: Updating ${vscodeSettingsFileStr}...' 
-    oldSettings=$(cat ${vscodeSettingsFileStr})
-    echo $oldSettings' ${builtins.toJSON settings}' | ${jq}/bin/jq -s add > ${vscodeSettingsFileStr}
+    echo 'updateSettings.nix: Updating ${vscodeSettingsFile}...' 
+    oldSettings=$(cat ${vscodeSettingsFile})
+    echo $oldSettings' ${builtins.toJSON settings}' | ${jq}/bin/jq -s add > ${vscodeSettingsFile}
   )'';
 
-  createEmptySettingsCmd = ''mkdir -p .vscode && echo "{}" > ${vscodeSettingsFileStr}'';
+  createEmptySettingsCmd = ''mkdir -p .vscode && echo "{}" > ${vscodeSettingsFile}'';
 in 
-  writeShellScriptBin ''vscodeNixUpdate-${lib.removeSuffix ".json" (builtins.baseNameOf vscodeSettingsFileStr)}''
+
+  writeShellScriptBin ''vscodeNixUpdate-${lib.removeSuffix ".json" (builtins.baseNameOf vscodeSettingsFile)}''
   (lib.optionalString (settings != {}) 
   (if createIfDoesNotExists then ''
-    [ ! -f "${vscodeSettingsFileStr}" ] && ${createEmptySettingsCmd}
+    [ ! -f "${vscodeSettingsFile}" ] && ${createEmptySettingsCmd}
     ${updateVSCodeSettingsCmd}
   ''
-  else ''[ -f "${vscodeSettingsFileStr}" ] && ${updateVSCodeSettingsCmd}''
+  else ''[ -f "${vscodeSettingsFile}" ] && ${updateVSCodeSettingsCmd}''
   ))
