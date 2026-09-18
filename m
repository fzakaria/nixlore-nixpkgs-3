From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gettext: move unpatched script with large closure into passthru
Date: Fri, 18 Sep 2026 22:47:26 +0000
Message-ID: <564740.patch.770f922f1366@nixpkgs.nixlore.dev>
In-Reply-To: <564740@nixpkgs.nixlore.dev>
References: <564740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564740/commits/770f922f1366d8d766cecdbc2f796329e0080bda
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gettext/default.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/development/libraries/gettext/default.nix b/pkgs/development/libraries/gettext/default.nix
index aa242f4e262a..a995ed3bdfab 100644
--- a/pkgs/development/libraries/gettext/default.nix
+++ b/pkgs/development/libraries/gettext/default.nix
@@ -5,6 +5,8 @@
   libiconv,
   bashNonInteractive,
   updateAutotoolsGnuConfigScriptsHook,
+  writeShellScriptBin,
+  python3,
 }:
 
 # Note: this package is used for bootstrapping fetchurl, and thus
@@ -107,6 +109,20 @@ stdenv.mkDerivation (finalAttrs: {
   enableParallelBuilding = true;
   enableParallelChecking = false; # fails sometimes
 
+  preFixup = ''
+    # Don't pull in large dependencies for scripts, but also don't leave them impurely executable
+    # Requires python, included in passthru instead
+    chmod a-x $out/bin/spit
+  '';
+
+  passthru.spit =
+    let
+      python = python3.withPackages (ps: [ ps.requests ]);
+    in
+    writeShellScriptBin "spit" ''
+      exec ${python.interpreter} ${finalAttrs.finalPackage.outPath}/bin/spit "$@"
+    '';
+
   __structuredAttrs = true;
 
   meta = {
