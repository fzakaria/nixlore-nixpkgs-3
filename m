From: "Tuomas Tynkkynen" <tuomas@tuxera.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/rename: Add temporary aliases for the system.nixos.* rename revert
Date: Wed, 25 Jul 2018 20:43:12 +0000
Message-ID: <44107.patch.d1f1355d6466@nixpkgs.nixlore.dev>
In-Reply-To: <44107@nixpkgs.nixlore.dev>
References: <44107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44107/commits/d1f1355d64661edf49c4c6b7ede1a89cfbd8bdd9
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See the previous commit for motivation.
---
 nixos/modules/rename.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
index 87ff4359edaf..40f66ccb26b2 100644
--- a/nixos/modules/rename.nix
+++ b/nixos/modules/rename.nix
@@ -4,6 +4,11 @@ with lib;
 
 {
   imports = [
+    # !!! These were renamed the other way, but got reverted later.
+    # !!! Drop these before 18.09 is released.
+    (mkRenamedOptionModule [ "system" "nixos" "stateVersion" ] [ "system" "stateVersion" ])
+    (mkRenamedOptionModule [ "system" "nixos" "defaultChannel" ] [ "system" "defaultChannel" ])
+
     (mkRenamedOptionModule [ "dysnomia" ] [ "services" "dysnomia" ])
     (mkRenamedOptionModule [ "environment" "x11Packages" ] [ "environment" "systemPackages" ])
     (mkRenamedOptionModule [ "environment" "enableBashCompletion" ] [ "programs" "bash" "enableCompletion" ])
