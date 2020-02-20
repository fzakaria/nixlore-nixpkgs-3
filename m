From: "Ryan Trinkle" <ryan@trinkle.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/printers: allow supplying raw ppd file
Date: Thu, 20 Feb 2020 03:58:39 +0000
Message-ID: <80601.patch.aa36a1674087@nixpkgs.nixlore.dev>
In-Reply-To: <80601@nixpkgs.nixlore.dev>
References: <80601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80601/commits/aa36a1674087c925211746f990be52445bb6577b
X-GitHub-Login: ryantrinkle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/printers.nix | 26 ++++++++++++++++++++++----
 1 file changed, 22 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/hardware/printers.nix b/nixos/modules/hardware/printers.nix
index 56b91933477d..bd7da2d706bf 100644
--- a/nixos/modules/hardware/printers.nix
+++ b/nixos/modules/hardware/printers.nix
@@ -6,12 +6,16 @@ let
     (concatStringsSep " "
       (mapAttrsToList (name: value: "-o '${name}'='${value}'") options)
     );
-  ensurePrinter = p: ''
+  ensurePrinter = p:
+    assert (p.model or null) == null || (p.ppd or null) == null;
+    assert (p.model or null) != null || (p.ppd or null) != null;
+    ''
     ${pkgs.cups}/bin/lpadmin -p '${p.name}' -E \
       ${optionalString (p.location != null) "-L '${p.location}'"} \
       ${optionalString (p.description != null) "-D '${p.description}'"} \
       -v '${p.deviceUri}' \
-      -m '${p.model}' \
+      ${if (p.model or null) != null then "-m '${p.model}'" else ""} \
+      ${if (p.ppd or null) != null then "-P '${p.ppd}'" else ""} \
       ${ppdOptionsString p.ppdOptions}
   '';
   ensureDefaultPrinter = name: ''
@@ -82,13 +86,27 @@ in {
               '';
             };
             model = mkOption {
-              type = types.str;
+              type = types.nullOr types.str;
               example = literalExample ''
                 gutenprint.''${lib.version.majorMinor (lib.getVersion pkgs.cups)}://brother-hl-5140/expert
               '';
+              default = null;
               description = ''
-                Location of the ppd driver file for the printer.
+                Model of the printer, in the form of a path to an installed PPD file.
                 <command>lpinfo -m</command> shows a list of supported models.
+                This option is incompatible with the `ppd` option.
+              '';
+            };
+            ppd = mkOption {
+              type = types.nullOr types.path;
+              example = literalExample ''
+                ./path/to/some_printer.ppd
+              '';
+              default = null;
+              description = ''
+                Path to a PPD file for the printer, usually supplied by the printer manufacturer.
+                The PPD does not need to be installed.
+                This option is incompatible with the `model` option.
               '';
             };
             ppdOptions = mkOption {
