From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] x16: add iedame to maintainers
Date: Fri, 01 Jan 2027 12:11:46 +0000
Message-ID: <610126.patch.e54425a9ae45@nixpkgs.nixlore.dev>
In-Reply-To: <610126@nixpkgs.nixlore.dev>
References: <610126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610126/commits/e54425a9ae45a8d73cb26a407b095ab08b65fa6b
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
index 6ef22105f05d..b80d0c1a136c 100644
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
   };
 })
