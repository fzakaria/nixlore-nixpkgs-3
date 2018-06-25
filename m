From: "Uli Baum" <xeji@cat3.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] 1password: use verifySignatureHook
Date: Mon, 25 Jun 2018 18:00:22 +0000
Message-ID: <42580.patch.aa4bfd212764@nixpkgs.nixlore.dev>
In-Reply-To: <42580@nixpkgs.nixlore.dev>
References: <42580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42580/commits/aa4bfd212764c5152a032d84390b4a40a43b5768
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/1password/default.nix | 14 ++++----------
 1 file changed, 4 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/misc/1password/default.nix b/pkgs/applications/misc/1password/default.nix
index 290097da1e59..90bd59037f28 100644
--- a/pkgs/applications/misc/1password/default.nix
+++ b/pkgs/applications/misc/1password/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchzip, gnupg, fetchpgpkey }:
+{ stdenv, fetchzip, fetchpgpkey, verifySignatureHook }:
 
 stdenv.mkDerivation rec {
   name = "1password-${version}";
@@ -24,9 +24,9 @@ stdenv.mkDerivation rec {
       }
     else throw "Architecture not supported";
 
-  nativeBuildInputs = [ gnupg ];
+  nativeBuildInputs = [ verifySignatureHook ];
 
-  key = fetchpgpkey {
+  publicKey = fetchpgpkey {
     url = https://keybase.io/1password/pgp_keys.asc;
     fingerprint = "3FEF9748469ADBE15DA7CA80AC2D62742012EA22";
     sha256 = "1v9gic59a3qim3fcffq77jrswycww4m1rd885lk5xgwr0qnqr019";
@@ -34,13 +34,7 @@ stdenv.mkDerivation rec {
 
   doCheck = true;
   checkPhase = ''
-    export GNUPGHOME=.gnupgtmp
-    rm -rf $GNUPGHOME # make sure it's a fresh empty dir
-    mkdir -p -m 700 $GNUPGHOME
-    # import upstream public key
-    cat ${key} | gpg --import -q
-    # check binary signature with upstream signing key
-    gpgv --keyring pubring.kbx op.sig op
+    verifySignature op.sig op
   '';
 
   installPhase = ''
