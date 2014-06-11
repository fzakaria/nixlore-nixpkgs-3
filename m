From: "Emery Hemingway" <emery@vfemail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] sodium: cleanup, run tests
Date: Wed, 11 Jun 2014 16:13:45 +0000
Message-ID: <2903.patch.4b62c41b68d0@nixpkgs.nixlore.dev>
In-Reply-To: <2903@nixpkgs.nixlore.dev>
References: <2903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2903/commits/4b62c41b68d05cbd6210abf9b0df9355f69f8ef5
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/sodium/default.nix | 46 +++++++++++--------
 1 file changed, 27 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/libraries/sodium/default.nix b/pkgs/development/libraries/sodium/default.nix
index 93f2ff0de6b6..e1ea32950574 100644
--- a/pkgs/development/libraries/sodium/default.nix
+++ b/pkgs/development/libraries/sodium/default.nix
@@ -1,28 +1,36 @@
 {stdenv, fetchurl}:
+
 let
-  s = # Generated upstream information
-  rec {
-    baseName="sodium";
-    version="0.5.0";
-    name="${baseName}-${version}";
-    hash="1w7rrnsvhhzhywrr3nhlhppv4kqzdszz3dwy8jrsv8lrj5hs181w";
-    url="http://download.dnscrypt.org/libsodium/releases/libsodium-0.5.0.tar.gz";
-    sha256="1w7rrnsvhhzhywrr3nhlhppv4kqzdszz3dwy8jrsv8lrj5hs181w";
-  };
-  buildInputs = [
-  ];
+  version="0.5.0";  
 in
 stdenv.mkDerivation {
-  inherit (s) name version;
-  inherit buildInputs;
+  name = "sodium-${version}";
+
   src = fetchurl {
-    inherit (s) url sha256;
+    url = "https://github.com/jedisct1/libsodium/releases/download/0.5.0/libsodium-${version}.tar.gz";
+    sha256="1w7rrnsvhhzhywrr3nhlhppv4kqzdszz3dwy8jrsv8lrj5hs181w";
   };
+
+  doCheck = true;
+
   meta = {
-    inherit (s) version;
-    description = ''A cryptography library with simple API'';
-    license = stdenv.lib.licenses.mit ;
-    maintainers = [stdenv.lib.maintainers.raskin];
-    platforms = stdenv.lib.platforms.linux;
+    description = "Sodium is a portable, cross-compilable fork of NaCl";
+    longDescription = ''
+      NaCl (pronounced "salt") is a new easy-to-use high-speed software library for network communication, encryption, decryption, signatures, etc.
+
+      NaCl's goal is to provide all of the core operations needed to build higher-level cryptographic tools.
+
+      Sodium is a portable, cross-compilable, installable, packageable fork of NaCl (based on the latest released upstream version nacl-20110221), with a compatible API.
+
+      The design choices, particularly in regard to the Curve25519 Diffie-Hellman function, emphasize security (whereas NIST curves emphasize "performance" at the cost of security), and "magic constants" in NaCl/Sodium have clear rationales.
+
+      The same cannot be said of NIST curves, where the specific origins of certain constants are not described by the standards.
+
+      And despite the emphasis on higher security, primitives are faster across-the-board than most implementations of the NIST standards.
+    '';
+    homepage = https://github.com/jedisct1/libsodium;
+    license = stdenv.lib.licenses.mit;
+    maintainers = with stdenv.lib.maintainers; [ raskin emery ];
+    platforms = stdenv.lib.platforms.all;
   };
 }
