From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 066/100] fetchurl: fix mirrorsFile
Date: Sun, 27 Oct 2019 10:49:40 +0000
Message-ID: <72074.patch.482ee582ba7b@nixpkgs.nixlore.dev>
In-Reply-To: <72074@nixpkgs.nixlore.dev>
References: <72074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72074/commits/482ee582ba7b1709a63d105fa57b62effa9a4429
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchurl/default.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
index 375dacfa9595..11060697187f 100644
--- a/pkgs/build-support/fetchurl/default.nix
+++ b/pkgs/build-support/fetchurl/default.nix
@@ -10,12 +10,14 @@ let
   # resulting store derivations (.drv files) much smaller, which in
   # turn makes nix-env/nix-instantiate faster.
   mirrorsFile =
-    buildPackages.runCommandNoCCLocal "mirrors-list" {
+    stdenvNoCC.mkDerivation {
+      name = "mirrors-list";
       env = stdenvNoCC.lib.mapAttrs (k: m: toString m) mirrors;
-    } ''
-      # !!! this is kinda hacky.
-      set | grep -E '^[a-zA-Z]+=.*://' > $out
-    '';
+      buildCommand = ''
+        # !!! this is kinda hacky.
+        set | grep -E '^[a-zA-Z]+=.*://' > $out
+      '';
+    };
 
   # Names of the master sites that are mirrored (i.e., "sourceforge",
   # "gnu", etc.).
