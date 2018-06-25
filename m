From: "Uli Baum" <xeji@cat3.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] build-support/setup-hooks: add verifySignatureHook
Date: Mon, 25 Jun 2018 18:00:21 +0000
Message-ID: <42580.patch.a534826e2aff@nixpkgs.nixlore.dev>
In-Reply-To: <42580@nixpkgs.nixlore.dev>
References: <42580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42580/commits/a534826e2aff259edc36e88bd117b2c4acec28c6
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../setup-hooks/verify-signature.sh           | 27 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 +++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/build-support/setup-hooks/verify-signature.sh

diff --git a/pkgs/build-support/setup-hooks/verify-signature.sh b/pkgs/build-support/setup-hooks/verify-signature.sh
new file mode 100644
index 000000000000..3d0f7b37c91e
--- /dev/null
+++ b/pkgs/build-support/setup-hooks/verify-signature.sh
@@ -0,0 +1,27 @@
+# Helper functions for verifying php signatures
+
+# importPublicKey
+# Add PGP public key contained in ${publicKey} to the keyring.
+# All imported keys will be trusted by verifySig
+_importPublicKey() {
+  if [ -z "${publicKey}" ]; then
+    echo "error: publicKey must be defined when using verifySignatureHook" >&2
+    exit 1
+  fi
+  gpg -q --import "${publicKey}"
+}
+
+
+# verifySignature SIGFILE DATAFILE
+# verify the signature SIGFILE for the file DATAFILE
+# if DATAFILE is omitted, it is derived from SIGFILE by dropping the .asc or .sig suffix
+verifySignature() {
+  gpgv --keyring pubring.kbx "$1" "$2" || exit 1
+}
+
+# create temporary gpg homedir
+export GNUPGHOME=$(readlink -f .gnupgtmp)
+rm -rf $GNUPGHOME # make sure it's a fresh empty dir
+mkdir -p -m 700 $GNUPGHOME
+
+preUnpackHooks+=(_importPublicKey)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3c7f7f47f338..56bc0d906523 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -102,6 +102,10 @@ with pkgs;
     { substitutions = { gnu_config = gnu-config;}; }
     ../build-support/setup-hooks/update-autotools-gnu-config-scripts.sh;
 
+  verifySignatureHook = makeSetupHook
+    { name = "verify-signature-hook"; deps = [ gnupg ]; }
+    ../build-support/setup-hooks/verify-signature.sh;
+
   gogUnpackHook = makeSetupHook {
     name = "gog-unpack-hook";
     deps = [ innoextract file-rename ]; }
