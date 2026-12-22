From: "Dimitar Nestorov" <8790386+dimitarnestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zig.fetchDeps: fix fetching in Darwin sandbox
Date: Tue, 22 Dec 2026 15:27:29 +0000
Message-ID: <606006.patch.62ee15b3340f@nixpkgs.nixlore.dev>
In-Reply-To: <606006@nixpkgs.nixlore.dev>
References: <606006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606006/commits/62ee15b3340fe9b8135db5f17a1fc571f3741248
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (DeepSeek V4.1 Flash 1214)
---
 pkgs/by-name/he/herdr-core/package.nix        |  4 -
 pkgs/by-name/he/herdr-desktop/package.nix     |  4 -
 .../compilers/zig/darwin-cacert-keychain.py   | 99 +++++++++++++++++++
 pkgs/development/compilers/zig/fetcher.nix    | 20 ++++
 4 files changed, 119 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/development/compilers/zig/darwin-cacert-keychain.py

diff --git a/pkgs/by-name/he/herdr-core/package.nix b/pkgs/by-name/he/herdr-core/package.nix
index f191511fb5c5..2057a93f9cdb 100644
--- a/pkgs/by-name/he/herdr-core/package.nix
+++ b/pkgs/by-name/he/herdr-core/package.nix
@@ -34,10 +34,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-vZqzquKU41j3NeEGdzJc/EvTSaz/JDXiHFRlQ9nE0Ls=";
 
-  # zig.fetchDeps fails in the Darwin sandbox with CertificateBundleLoadFailure:
-  # Zig reads its root certificates from the system keychains, which the
-  # sandbox hides. The output is the same on every platform, so Darwin builds
-  # take it from the cache; without one, build it with `--option sandbox false`.
   zigDeps = zig_0_16.fetchDeps {
     inherit (finalAttrs) pname version;
     src = "${finalAttrs.src}/vendor/ghostty";
diff --git a/pkgs/by-name/he/herdr-desktop/package.nix b/pkgs/by-name/he/herdr-desktop/package.nix
index a6cb643f7cba..81d3e74af4ef 100644
--- a/pkgs/by-name/he/herdr-desktop/package.nix
+++ b/pkgs/by-name/he/herdr-desktop/package.nix
@@ -47,10 +47,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-o+FGd+1LlDLYLSI7ijxaXsqexUElvsDk0S8OSzGzXyo=";
 
-  # zig.fetchDeps fails in the Darwin sandbox with CertificateBundleLoadFailure:
-  # Zig reads its root certificates from the system keychains, which the
-  # sandbox hides. The output is the same on every platform, so Darwin builds
-  # take it from the cache; without one, build it with `--option sandbox false`.
   zigDeps = zig_0_16.fetchDeps {
     inherit (finalAttrs) pname version;
     src = "${finalAttrs.src}/vendor/ghostty";
diff --git a/pkgs/development/compilers/zig/darwin-cacert-keychain.py b/pkgs/development/compilers/zig/darwin-cacert-keychain.py
new file mode 100644
index 000000000000..54b5abb56e25
--- /dev/null
+++ b/pkgs/development/compilers/zig/darwin-cacert-keychain.py
@@ -0,0 +1,99 @@
+#!/usr/bin/env python3
+"""Convert a PEM CA bundle to a minimal Apple keychain database.
+
+Zig on macOS only reads system keychains for its TLS roots.  Writing the 
+Nixpkgs CA bundle into the keychain format lets an interposed open() redirect
+Zig's hard-coded keychain paths to the output of this script inside the sandbox
+"""
+
+import base64
+import re
+import struct
+import sys
+
+PEM_CERTIFICATE = re.compile(
+    rb"-----BEGIN CERTIFICATE-----(.*?)-----END CERTIFICATE-----",
+    re.DOTALL,
+)
+
+# struct ApplDbHeader
+APPL_DB_HEADER = struct.Struct(">4sIIII")
+# struct ApplDbSchema
+APPL_DB_SCHEMA = struct.Struct(">II")
+# struct TableHeader
+TABLE_HEADER = struct.Struct(">7I")
+# struct X509CertHeader
+X509_CERT_HEADER = struct.Struct(">15I")
+
+X509_CERTIFICATE = 0x80001000
+HEADER_SIZE = APPL_DB_HEADER.size
+SCHEMA_OFFSET = HEADER_SIZE
+
+
+def main() -> None:
+    if len(sys.argv) != 3:
+        raise SystemExit(f"usage: {sys.argv[0]} CA-BUNDLE OUTPUT")
+
+    with open(sys.argv[1], "rb") as bundle_file:
+        pem = bundle_file.read()
+
+    certificates = [
+        base64.b64decode(b"".join(match.split()))
+        for match in PEM_CERTIFICATE.findall(pem)
+    ]
+    if not certificates:
+        raise SystemExit(f"no certificates found in {sys.argv[1]}")
+
+    table_header_size = TABLE_HEADER.size
+    records_start = table_header_size + 4 * len(certificates)
+    assert records_start % 4 == 0
+
+    records = []
+    record_offsets = []
+    offset = records_start
+    for index, certificate in enumerate(certificates):
+        record_offsets.append(offset)
+        header = X509_CERT_HEADER.pack(
+            X509_CERT_HEADER.size + len(certificate),
+            index + 1,
+            0,
+            0,
+            len(certificate),
+            *([0] * 10),
+        )
+        record = header + certificate
+        record += b"\0" * (-len(record) % 4)
+        records.append(record)
+        offset += len(record)
+
+    keychain = bytearray()
+    # ApplDbHeader: signature, version, header_size, schema_offset, auth_offset
+    keychain += APPL_DB_HEADER.pack(
+        b"kych", 0, HEADER_SIZE, SCHEMA_OFFSET, 0
+    )
+    assert len(keychain) == SCHEMA_OFFSET
+
+    # ApplDbSchema followed by one table offset, relative to schema_offset.
+    table_offset = APPL_DB_SCHEMA.size + 4
+    keychain += APPL_DB_SCHEMA.pack(table_offset, 1)
+    keychain += struct.pack(">I", table_offset)
+
+    # TableHeader, record offset list, and aligned certificate records.
+    keychain += TABLE_HEADER.pack(
+        offset, X509_CERTIFICATE, len(certificates), 0, 0, 0, 0
+    )
+    for record_offset in record_offsets:
+        keychain += struct.pack(">I", record_offset)
+    assert len(keychain) == SCHEMA_OFFSET + table_offset + records_start
+    for record in records:
+        keychain += record
+
+    if len(keychain) > 0xFFFFFFFF:
+        raise SystemExit("keychain database is too large")
+
+    with open(sys.argv[2], "wb") as output_file:
+        output_file.write(keychain)
+
+
+if __name__ == "__main__":
+    main()
diff --git a/pkgs/development/compilers/zig/fetcher.nix b/pkgs/development/compilers/zig/fetcher.nix
index 26cdec821886..24bf90b11390 100644
--- a/pkgs/development/compilers/zig/fetcher.nix
+++ b/pkgs/development/compilers/zig/fetcher.nix
@@ -2,7 +2,22 @@
   lib,
   zig,
   stdenvNoCC,
+  runCommand,
+  python3Minimal,
+  cacert,
+  libredirect,
 }:
+
+let
+  darwinKeychain =
+    runCommand "darwin-cacert.keychain"
+      {
+        nativeBuildInputs = [ python3Minimal ];
+      }
+      ''
+        python3 ${./darwin-cacert-keychain.py} "${cacert}/etc/ssl/certs/ca-bundle.crt" $out
+      '';
+in
 lib.extendMkDerivation {
   constructDrv = stdenvNoCC.mkDerivation;
 
@@ -44,6 +59,11 @@ lib.extendMkDerivation {
           mkdir -p "$ZIG_GLOBAL_CACHE_DIR/tmp"
         ''}
 
+        ${lib.optionalString stdenvNoCC.hostPlatform.isDarwin ''
+          export DYLD_INSERT_LIBRARIES="${libredirect}/lib/libredirect.dylib"
+          export NIX_REDIRECTS="/System/Library/Keychains/SystemRootCertificates.keychain=${darwinKeychain}:/Library/Keychains/System.keychain=${darwinKeychain}"
+        ''}
+
         zig build --fetch${lib.optionalString fetchAll "=all"}
 
         runHook postBuild
