From: =?utf-8?q?Dimitrije_Radojevi=C4=87?= <me@dimitrije.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] oxcaml: 5.2.0+ox -> 5.4.0-ox9
Date: Mon, 14 Dec 2026 00:44:18 +0000
Message-ID: <602140.patch.82e3e77f03bc@nixpkgs.nixlore.dev>
In-Reply-To: <602140@nixpkgs.nixlore.dev>
References: <602140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602140/commits/82e3e77f03bcfe6f54133aa5649ca05d1651a05e
X-GitHub-Login: dimitrijer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214004418.VWs6enEkOcvTECpjKYk2-td7vxloJZBaQXdLNNhxr_Q@z>

OxCaml moved to an OCaml 5.4-based release line. The current Jane Street
v0.18 preview libraries require 5.4.0-ox9.

Following upstream's default.nix: drop --enable-runtime5 (now the only
runtime), set dontFixLibtool, and drop the vectorizer .dump.expected
workaround.

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
---
 pkgs/by-name/ox/oxcaml/package.nix | 23 ++++++++++++-----------
 1 file changed, 12 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ox/oxcaml/package.nix b/pkgs/by-name/ox/oxcaml/package.nix
index 5b6f151c294b..67f99a8c4894 100644
--- a/pkgs/by-name/ox/oxcaml/package.nix
+++ b/pkgs/by-name/ox/oxcaml/package.nix
@@ -1,5 +1,5 @@
 # This derivation is based on upstream:
-# https://github.com/oxcaml/oxcaml/blob/2fa02927477e84914033bb252723bcd0bb56a5ec/default.nix
+# https://github.com/oxcaml/oxcaml/blob/c4aac9393f6763c9697206a972e112eb89bcc244/default.nix
 {
   lib,
   stdenv,
@@ -26,7 +26,8 @@
   framePointers ? addressSanitizer,
   multidomain ? false,
   ocamltest ? true,
-  pollInsertion ? false,
+  # configure only allows multiple domains with poll insertion enabled.
+  pollInsertion ? multidomain,
   stackChecks ? false,
   warnError ? true,
   syntaxQuotations ? false,
@@ -69,18 +70,17 @@ in
 
 effectiveStdenv.mkDerivation {
   pname = "oxcaml";
-  version = "5.2.0+ox";
+  version = "5.4.0-ox9";
 
   src = fetchFromGitHub {
     owner = "oxcaml";
     repo = "oxcaml";
-    # The 5.2.0minus-40 tag at time of writing.
-    rev = "2fa02927477e84914033bb252723bcd0bb56a5ec";
-    hash = "sha256-W5/JMiZJvelNtnQZ1KvkvgzsdxKls/0BPO4Zw/XRT6I=";
+    # The 5.4.0-ox9 tag at time of writing.
+    rev = "c4aac9393f6763c9697206a972e112eb89bcc244";
+    hash = "sha256-9JcNBPHqfR4Ga+4G4cSH2unoeQaLYDtbMC4pSsGAAIM=";
   };
 
   configureFlags = [
-    "--enable-runtime5"
     "--cache-file=/dev/null"
     "--with-objcopy=${llvm}/bin/llvm-objcopy"
     "--enable-assembler-suitable-for-dissector=${llvm}/bin/llvm-mc"
@@ -123,6 +123,10 @@ effectiveStdenv.mkDerivation {
   separateDebugInfo = false;
   setOutputFlags = false;
 
+  # Nothing here runs libtool, so stop configurePhase from rewriting
+  # sys_lib_search_path in the checked-in build-aux/ltmain.sh.
+  dontFixLibtool = true;
+
   postPatch = ''
     substituteInPlace Makefile Makefile.ox \
       --replace-fail 'SHELL = /usr/bin/env bash' 'SHELL = ${bash}/bin/bash'
@@ -132,9 +136,6 @@ effectiveStdenv.mkDerivation {
       testsuite/tests/typing-jkind-bounds/poly-variant-limit/test_ikinds.ml \
       --replace-fail '/usr/bin/env bash' '${bash}/bin/bash'
 
-    # Upstream has this file on main branch, empty.
-    touch oxcaml/tests/backend/vectorizer/test_register_compatible_vectorized.cmx.dump.expected
-
     patchShebangs --build .
   '';
 
@@ -178,7 +179,7 @@ effectiveStdenv.mkDerivation {
   passthru = {
     # Read by nixpkgs' findlib and the OCaml build-support helpers.
     nativeCompilers = true;
-    inherit bootCompiler;
+    inherit bootCompiler multidomain;
   };
 
   meta = {
