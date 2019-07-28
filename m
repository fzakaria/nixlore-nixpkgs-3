From: "Bart Bakker" <bart@thesoftwarecraft.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firejail: allow wrapping .desktop applications
Date: Sun, 28 Jul 2019 20:19:40 +0000
Message-ID: <65525.patch.5f8c6f262a5c@nixpkgs.nixlore.dev>
In-Reply-To: <65525@nixpkgs.nixlore.dev>
References: <65525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65525/commits/5f8c6f262a5c3f281c38218e83e50e336657645e
X-GitHub-Login: bjpbakker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In addition to wrapping binaries it's convenient to wrap the 'Exec' attribute in
.desktop files with firejail. For example, wrapping the firefox binary with firejail
removes the firefox.desktop file so you cannot start firefox using an
application launches like in Gnome.

This patch allows to specify an attribute set of applications whose desktop file
to wrap. For convenience it allows wrapping their binary through the same config
element. Since firejail options cannot be part of the desktop file attribute, a
separate option is provided for those.
---
 nixos/modules/programs/firejail.nix | 51 +++++++++++++++++++++++++++--
 1 file changed, 49 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/firejail.nix b/nixos/modules/programs/firejail.nix
index 46ee4bc0f7a0..07787a6dcf50 100644
--- a/nixos/modules/programs/firejail.nix
+++ b/nixos/modules/programs/firejail.nix
@@ -5,6 +5,13 @@ with lib;
 let
   cfg = config.programs.firejail;
 
+  applicationBinaries =
+    let
+      withBinary = _: application: application.binary != null;
+      toBinary = _: application: "${application.jailOptions} ${application.binary}";
+    in
+      mapAttrs toBinary (filterAttrs withBinary cfg.wrappedApplications);
+
   wrappedBins = pkgs.stdenv.mkDerivation rec {
     name = "firejail-wrapped-binaries";
     nativeBuildInputs = with pkgs; [ makeWrapper ];
@@ -16,7 +23,21 @@ let
       /run/wrappers/bin/firejail ${binary} "\$@"
       _EOF
       chmod 0755 $out/bin/${command}
-      '') cfg.wrappedBinaries)}
+      '') (cfg.wrappedBinaries // applicationBinaries))}
+    '';
+  };
+
+  wrappedApps = pkgs.stdenv.mkDerivation rec {
+    name = "firejail-wrapped-applications";
+    nativeBuildInputs = with pkgs; [ makeWrapper ];
+    buildCommand = ''
+      mkdir -p $out/share/applications
+      ${lib.concatStringsSep "\n" (lib.mapAttrsToList (name: app: ''
+      cat ${app.desktopFile} \
+          | sed -e 's:^Exec\s*=:Exec=/run/wrappers/bin/firejail ${app.jailOptions}:' \
+          > $out/share/applications/${name}.desktop
+      chmod 0555 $out/share/applications/${name}.desktop
+      '') cfg.wrappedApplications)}
     '';
   };
 
@@ -36,12 +57,38 @@ in {
         not wrapped if they specify the absolute path to the binary.
       '';
     };
+
+    wrappedApplications = mkOption {
+      type = types.attrsOf (types.submodule {
+        options = {
+          binary = mkOption {
+            type = types.nullOr types.string;
+            description = ''
+              If set, wrap the binary in firejail and place it in the global path.
+            '';
+          };
+          desktopFile = mkOption {
+            type = types.string;
+            description = ''
+              Wrap the desktop file 'Exec' in firejail.
+            '';
+          };
+          jailOptions = mkOption {
+            type = types.str;
+            default = "";
+            description = ''
+              Options to pass on to firejail.
+            '';
+          };
+        };
+      });
+    };
   };
 
   config = mkIf cfg.enable {
     security.wrappers.firejail.source = "${lib.getBin pkgs.firejail}/bin/firejail";
 
-    environment.systemPackages = [ wrappedBins ];
+    environment.systemPackages = [ wrappedBins wrappedApps ];
   };
 
   meta.maintainers = with maintainers; [ peterhoeg ];
