From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] x16: add iedame to maintainers
Date: Fri, 01 Jan 2027 12:11:45 +0000
Message-ID: <610126.patch.1b50f7d7ee76@nixpkgs.nixlore.dev>
In-Reply-To: <610126@nixpkgs.nixlore.dev>
References: <610126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610126/commits/1b50f7d7ee76d1a3e2f86f43ed1f098b933fda87
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/x1/x16/package.nix | 5 ++++-
 pkgs/by-name/x1/x16/rom.nix     | 5 ++++-
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/x1/x16/package.nix b/pkgs/by-name/x1/x16/package.nix
index 40fbf352ecb7..51fe637b8f83 100644
--- a/pkgs/by-name/x1/x16/package.nix
+++ b/pkgs/by-name/x1/x16/package.nix
@@ -62,7 +62,10 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Official emulator of CommanderX16 8-bit computer";
     changelog = "https://github.com/X16Community/x16-emulator/blob/${finalAttrs.src.rev}/RELEASES.md";
     license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [ pluiedev ];
+    maintainers = with lib.maintainers; [
+      iedame
+      pluiedev
+    ];
     mainProgram = "x16emu";
     inherit (SDL2.meta) platforms;
   };
diff --git a/pkgs/by-name/x1/x16/rom.nix b/pkgs/by-name/x1/x16/rom.nix
index e3a80a6daf62..eed799b2643f 100644
--- a/pkgs/by-name/x1/x16/rom.nix
+++ b/pkgs/by-name/x1/x16/rom.nix
@@ -56,7 +56,10 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/X16Community/x16-rom";
     description = "ROM file for CommanderX16 8-bit computer";
     license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [ pluiedev ];
+    maintainers = with lib.maintainers; [
+      iedame
+      pluiedev
+    ];
     inherit (cc65.meta) platforms;
     broken = stdenv.hostPlatform.isDarwin;
   };
