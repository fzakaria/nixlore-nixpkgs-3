From: "imikado" <imikado@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] godot: add dlopen-noted libs to export-bin test
Date: Wed, 16 Dec 2026 19:58:15 +0000
Message-ID: <603384.patch.a57a377218a3@nixpkgs.nixlore.dev>
In-Reply-To: <603384@nixpkgs.nixlore.dev>
References: <603384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603384/commits/a57a377218a334aa5ea8f995e1011446badee46b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit 7f22e596d28f537c571300e102579ef44b4e9947)
---
 pkgs/development/tools/godot/common.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/tools/godot/common.nix b/pkgs/development/tools/godot/common.nix
index 79c711cba58a..f24926e5d3be 100644
--- a/pkgs/development/tools/godot/common.nix
+++ b/pkgs/development/tools/godot/common.nix
@@ -336,6 +336,14 @@ let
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
