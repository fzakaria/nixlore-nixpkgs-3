From: "Maarten Hoogendoorn" <maarten@moretea.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] makeTest: Add 'extraQemuOpts'
Date: Mon, 12 Dec 2016 14:08:59 +0000
Message-ID: <21098.patch.ddc2419cae97@nixpkgs.nixlore.dev>
In-Reply-To: <21098@nixpkgs.nixlore.dev>
References: <21098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21098/commits/ddc2419cae977c566bf10aea2d05572511d7a423
X-GitHub-Login: moretea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows one for example to override the CPU settings to enable
nested KVM.
---
 nixos/lib/testing.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/nixos/lib/testing.nix b/nixos/lib/testing.nix
index 7fad5cbc3cd9..95a81dbd4f62 100644
--- a/nixos/lib/testing.nix
+++ b/nixos/lib/testing.nix
@@ -74,6 +74,7 @@ rec {
     , makeCoverageReport ? false
     , enableOCR ? false
     , name ? "unnamed"
+    , extraQemuOpts ? null # Extra options for QEMU passed to all VM's. String expected
     , ...
     } @ t:
 
@@ -114,15 +115,17 @@ rec {
             ${lib.optionalString enableOCR "--prefix PATH : '${ocrProg}/bin'"} \
             --run "testScript=\"\$(cat $out/test-script)\"" \
             --set testScript '$testScript' \
-            --set VLANS '${toString vlans}'
+            --set VLANS '${toString vlans}' \
+            ${lib.optionalString (extraQemuOpts != null) ''--set QEMU_OPTS ${lib.escapeShellArg extraQemuOpts}''}
           ln -s ${testDriver}/bin/nixos-test-driver $out/bin/nixos-run-vms
           wrapProgram $out/bin/nixos-run-vms \
             --add-flags "$vms" \
             ${lib.optionalString enableOCR "--prefix PATH : '${ocrProg}/bin'"} \
             --set tests 'startAll; joinAll;' \
             --set VLANS '${toString vlans}' \
-            ${lib.optionalString (builtins.length vms == 1) "--set USE_SERIAL 1"}
-        ''; # "
+            ${lib.optionalString (builtins.length vms == 1) "--set USE_SERIAL 1"} \
+            ${lib.optionalString (extraQemuOpts != null) ''--set QEMU_OPTS ${lib.escapeShellArg extraQemuOpts}''}
+        '';
 
       passMeta = drv: drv // lib.optionalAttrs (t ? meta) {
         meta = (drv.meta or {}) // t.meta;
