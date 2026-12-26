From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] drbd: patch unpatched python script in passthru
Date: Sat, 26 Dec 2026 21:28:04 +0000
Message-ID: <607777.patch.d028e1e0df9b@nixpkgs.nixlore.dev>
In-Reply-To: <607777@nixpkgs.nixlore.dev>
References: <607777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607777/commits/d028e1e0df9b8ebf641f1c85e436c2041e29ebf2
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/drbd/package.nix | 23 ++++++++++++++++++++++-
 1 file changed, 22 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/dr/drbd/package.nix b/pkgs/by-name/dr/drbd/package.nix
index 7bdba27411d8..ee942d060047 100644
--- a/pkgs/by-name/dr/drbd/package.nix
+++ b/pkgs/by-name/dr/drbd/package.nix
@@ -17,6 +17,8 @@
   udevCheckHook,
   gettext,
   versionCheckHook,
+  writeShellScriptBin,
+  python3,
 
   # drbd-utils are compiled twice, once with forOCF = true to extract
   # its OCF definitions for use in the ocf-resource-agents derivation,
@@ -117,7 +119,26 @@ stdenv.mkDerivation (finalAttrs: {
   versionCheckProgram = [ "${placeholder "out"}/bin/drbdadm" ];
   versionCheckProgramArg = "--version";
 
-  passthru.tests.drbd = nixosTests.drbd;
+  preFixup = ''
+    # Don't pull in large dependencies for scripts, but also don't leave them impurely executable
+    # Requires python, included in passthru instead
+    chmod a-x $out/lib/drbd/tnf-drbd-fence.py
+  '';
+
+  passthru = {
+    tests.drbd = nixosTests.drbd;
+
+    tnf-drbd-fence =
+      let
+        python = python3.withPackages (ps: [
+          ps.lxml
+          ps.python-dateutil
+        ]);
+      in
+      writeShellScriptBin "tnf-drbd-fence.py" ''
+        exec ${python.interpreter} ${finalAttrs.finalPackage}/lib/drbd/tnf-drbd-fence.py "$@"
+      '';
+  };
 
   __structuredAttrs = true;
 
