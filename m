From: "Julien Moutinho" <julm@sourcephile.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] knot: fix keymgr permissions
Date: Wed, 12 Feb 2020 15:27:08 +0000
Message-ID: <79928.patch.42e3c87d0a8b@nixpkgs.nixlore.dev>
In-Reply-To: <79928@nixpkgs.nixlore.dev>
References: <79928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79928/commits/42e3c87d0a8b7a9b5a6ff1945f14db67ab9122a7
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/knot.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/networking/knot.nix b/nixos/modules/services/networking/knot.nix
index 47364ecb8464..05060dbab487 100644
--- a/nixos/modules/services/networking/knot.nix
+++ b/nixos/modules/services/networking/knot.nix
@@ -13,7 +13,12 @@ let
     ln -s ${configFile} $out
     knotc --config=${configFile} conf-check
   '';
-
+  keymgr = pkgs.writeShellScriptBin "keymgr" ''
+    ${pkgs.systemd}/bin/systemd-run --pipe \
+     --uid knot --working-directory="$PWD" \
+     -p DynamicUser=yes -p StateDirectory=knot \
+    ${cfg.package}/bin/keymgr --config=${configFile} "$@"
+  '';
   knot-cli-wrappers = pkgs.stdenv.mkDerivation {
     name = "knot-cli-wrappers";
     buildInputs = [ pkgs.makeWrapper ];
@@ -22,8 +27,6 @@ let
       makeWrapper ${cfg.package}/bin/knotc "$out/bin/knotc" \
         --add-flags "--config=${configFile}" \
         --add-flags "--socket=${socketFile}"
-      makeWrapper ${cfg.package}/bin/keymgr "$out/bin/keymgr" \
-        --add-flags "--config=${configFile}"
       for executable in kdig khost kjournalprint knsec3hash knsupdate kzonecheck
       do
         ln -s "${cfg.package}/bin/$executable" "$out/bin/$executable"
@@ -90,6 +93,6 @@ in {
       };
     };
 
-    environment.systemPackages = [ knot-cli-wrappers ];
+    environment.systemPackages = [ knot-cli-wrappers keymgr ];
   };
 }
