From: "Maarten Hoogendoorn" <maarten@moretea.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Make extraQemuOpts a list
Date: Mon, 12 Dec 2016 14:09:00 +0000
Message-ID: <21098.patch.9c64719b6227@nixpkgs.nixlore.dev>
In-Reply-To: <21098@nixpkgs.nixlore.dev>
References: <21098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21098/commits/9c64719b622789267e6d679d55177db4b7570a8a
X-GitHub-Login: moretea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/testing.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/nixos/lib/testing.nix b/nixos/lib/testing.nix
index 95a81dbd4f62..ef539c340159 100644
--- a/nixos/lib/testing.nix
+++ b/nixos/lib/testing.nix
@@ -74,7 +74,7 @@ rec {
     , makeCoverageReport ? false
     , enableOCR ? false
     , name ? "unnamed"
-    , extraQemuOpts ? null # Extra options for QEMU passed to all VM's. String expected
+    , extraQemuOpts ? [] # Extra options for QEMU passed to all VM's.
     , ...
     } @ t:
 
@@ -96,6 +96,10 @@ rec {
 
       ocrProg = tesseract.override { enableLanguages = [ "eng" ]; };
 
+      # Shell escape extra qemu arguments
+      escapedQemuOpts = builtins.concatStringsSep " " (builtins.map (arg: lib.replaceStrings ["'"] ["'\\''"] arg) extraQemuOpts);
+      qemuOpts = lib.optionalString ((builtins.length extraQemuOpts) > 0) "--set QEMU_OPTS '${escapedQemuOpts}'";
+
       # Generate onvenience wrappers for running the test driver
       # interactively with the specified network, and for starting the
       # VMs from the command line.
@@ -116,7 +120,7 @@ rec {
             --run "testScript=\"\$(cat $out/test-script)\"" \
             --set testScript '$testScript' \
             --set VLANS '${toString vlans}' \
-            ${lib.optionalString (extraQemuOpts != null) ''--set QEMU_OPTS ${lib.escapeShellArg extraQemuOpts}''}
+            ${qemuOpts}
           ln -s ${testDriver}/bin/nixos-test-driver $out/bin/nixos-run-vms
           wrapProgram $out/bin/nixos-run-vms \
             --add-flags "$vms" \
@@ -124,7 +128,7 @@ rec {
             --set tests 'startAll; joinAll;' \
             --set VLANS '${toString vlans}' \
             ${lib.optionalString (builtins.length vms == 1) "--set USE_SERIAL 1"} \
-            ${lib.optionalString (extraQemuOpts != null) ''--set QEMU_OPTS ${lib.escapeShellArg extraQemuOpts}''}
+            ${qemuOpts}
         '';
 
       passMeta = drv: drv // lib.optionalAttrs (t ? meta) {
