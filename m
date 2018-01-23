From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/acpid: use writeShellScriptBin instead
Date: Tue, 23 Jan 2018 11:46:53 +0000
Message-ID: <34190.patch.d9ffcdfdba3d@nixpkgs.nixlore.dev>
In-Reply-To: <34190@nixpkgs.nixlore.dev>
References: <34190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34190/commits/d9ffcdfdba3de23089bc38be9dcdef9416cb7f86
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/acpid.nix |  2 +-
 pkgs/build-support/trivial-builders.nix   | 12 ------------
 2 files changed, 1 insertion(+), 13 deletions(-)

diff --git a/nixos/modules/services/hardware/acpid.nix b/nixos/modules/services/hardware/acpid.nix
index c0e74ac0ac66..f69706ebff34 100644
--- a/nixos/modules/services/hardware/acpid.nix
+++ b/nixos/modules/services/hardware/acpid.nix
@@ -31,7 +31,7 @@ let
           ''
             fn=$out/${name}
             echo "event=${handler.event}" > $fn
-            echo "action=${pkgs.writeShellScript "${name}.sh" handler.action } '%e'" >> $fn
+            echo "action=${pkgs.writeShellScriptBin "${name}.sh" handler.action }/bin/${name}.sh '%e'" >> $fn
           '';
         in concatStringsSep "\n" (mapAttrsToList f (canonicalHandlers // config.services.acpid.handlers))
       }
diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
index 32b39add4ac1..9664abeb4651 100644
--- a/pkgs/build-support/trivial-builders.nix
+++ b/pkgs/build-support/trivial-builders.nix
@@ -58,18 +58,6 @@ rec {
   writeScriptBin = name: text: writeTextFile {inherit name text; executable = true; destination = "/bin/${name}";};
 
   # Create a Shell script, check its syntax
-  writeShellScript = name : text :
-    writeTextFile {
-      inherit name;
-      executable = true;
-      text = ''
-        #!${stdenv.shell}
-        ${text}
-        '';
-      checkPhase = ''
-        ${stdenv.shell} -n $out
-      '';
-    };
   writeShellScriptBin = name : text :
     writeTextFile {
       inherit name;
