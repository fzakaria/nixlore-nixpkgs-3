From: "Uli Baum" <xeji@cat3.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] build-support/setup-hooks: add verifySignatureHook
Date: Sun, 08 Jul 2018 21:23:52 +0000
Message-ID: <43233.patch.317ece1f2233@nixpkgs.nixlore.dev>
In-Reply-To: <43233@nixpkgs.nixlore.dev>
References: <43233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43233/commits/317ece1f223361b3df9f45f57dda803bd940373b
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../setup-hooks/verify-signature.sh           | 45 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 ++
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/build-support/setup-hooks/verify-signature.sh

diff --git a/pkgs/build-support/setup-hooks/verify-signature.sh b/pkgs/build-support/setup-hooks/verify-signature.sh
new file mode 100644
index 000000000000..749bdf4089b4
--- /dev/null
+++ b/pkgs/build-support/setup-hooks/verify-signature.sh
@@ -0,0 +1,45 @@
+# Helper functions for verifying (detached) PGP signatures
+
+# importPublicKey
+# Add PGP public key contained in ${publicKey} to the keyring.
+# All imported keys will be trusted by verifySig
+_importPublicKey() {
+  if [ -z "$signaturePublicKey" ]; then
+    echo "error: verifySignatureHook requires signaturePublicKey" >&2
+    exit 1
+  fi
+  gpg -q --import "$signaturePublicKey"
+}
+
+
+# verifySignature SIGFILE DATAFILE UNCOMPRESS
+# verify the signature SIGFILE for the file DATAFILE
+# if DATAFILE is omitted, it is derived from SIGFILE by dropping the .asc or .sig suffix
+# if UNCOMPRESS is set, uncompress DATAFILE before verification
+verifySignature() {
+  if [ -z "$3" ]; then
+    gpgv --keyring pubring.kbx "$1" "$2" || exit 1
+  else
+    gunzip -c "$2" | gpgv --keyring pubring.kbx "$1" - || exit 1
+  fi
+}
+
+
+# verifySrcSignature 
+# verify the signature $srcSignature for source file $src
+verifySrcSignature() {
+  _importPublicKey
+  [ -z "$srcSignature" ] && return
+  verifySignature "$srcSignature" "$src" "$signatureUncompressed"
+}
+
+
+# setup
+
+# create temporary gpg homedir
+export GNUPGHOME=$(readlink -f .gnupgtmp)
+rm -rf $GNUPGHOME # make sure it's a fresh empty dir
+mkdir -p -m 700 $GNUPGHOME
+
+# automatically check the signature before unpack if srcSignature is set
+preUnpackHooks+=(verifySrcSignature)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ccb1be89e430..b5f9dc4d4659 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -86,6 +86,10 @@ with pkgs;
     { substitutions = { gnu_config = gnu-config;}; }
     ../build-support/setup-hooks/update-autotools-gnu-config-scripts.sh;
 
+  verifySignatureHook = makeSetupHook
+    { name = "verify-signature-hook"; deps = [ gnupg ]; }
+    ../build-support/setup-hooks/verify-signature.sh;
+
   gogUnpackHook = makeSetupHook {
     name = "gog-unpack-hook";
     deps = [ innoextract file-rename ]; }
