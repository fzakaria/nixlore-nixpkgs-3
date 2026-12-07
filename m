From: "imikado" <imikado@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/77] godot: add dlopen-noted libs to export-bin test
Date: Mon, 07 Dec 2026 12:51:25 +0000
Message-ID: <598753.patch.7f22e596d28f@nixpkgs.nixlore.dev>
In-Reply-To: <598753@nixpkgs.nixlore.dev>
References: <598753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598753/commits/7f22e596d28f537c571300e102579ef44b4e9947
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/tools/godot/common.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/tools/godot/common.nix b/pkgs/development/tools/godot/common.nix
index d2dffb51ce67..b141c8d37956 100644
--- a/pkgs/development/tools/godot/common.nix
+++ b/pkgs/development/tools/godot/common.nix
@@ -337,6 +337,14 @@ let
                     nativeBuildInputs =
                       prev.nativeBuildInputs or [ ] ++ lib.optional stdenv.hostPlatform.isElf autoPatchelfHook;
 
+                    # libraries listed in the 4.8+ templates' .note.dlopen section
+                    buildInputs =
+                      prev.buildInputs or [ ]
+                      ++ lib.optionals (stdenv.hostPlatform.isLinux && lib.versionAtLeast version "4.8") [
+                        dbus
+                        udev
+                      ];
+
                     # stripping dlls results in:
                     # Failed to load System.Private.CoreLib.dll (error code 0x8007000B)
                     stripExclude = lib.optionals withMono [ "*.dll" ];
