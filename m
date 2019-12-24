From: "Oren Rozen" <countoren@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/18] vscodeEnv updateSettings for keybindings change keybindings file name parameter type from path to string
Date: Tue, 24 Dec 2019 18:19:00 +0000
Message-ID: <76427.patch.88b972168e3f@nixpkgs.nixlore.dev>
In-Reply-To: <76427@nixpkgs.nixlore.dev>
References: <76427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76427/commits/88b972168e3ff77ed9ad64fb5550a824521a306e
X-GitHub-Login: countoren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vscode-extensions/vscodeEnv.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/vscode-extensions/vscodeEnv.nix b/pkgs/misc/vscode-extensions/vscodeEnv.nix
index 2370f6d4da4a..42a46674b27f 100644
--- a/pkgs/misc/vscode-extensions/vscodeEnv.nix
+++ b/pkgs/misc/vscode-extensions/vscodeEnv.nix
@@ -42,7 +42,7 @@ let
   updateKeybindingsCmd = updateSettings {
     settings = keybindings;
     createIfDoesNotExists = createKeybindingsIfDoesNotExists;
-    vscodeSettingsFile = .vscode/keybindings.json;
+    vscodeSettingsFile = ".vscode/keybindings.json";
   };
 
   vscodeExts2nix = import ./vscodeExts2nix.nix { 
