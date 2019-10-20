From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mbedtls: add patch for CVE-2019-16910
Date: Sun, 20 Oct 2019 16:31:15 +0000
Message-ID: <71452.patch.56d4a590c891@nixpkgs.nixlore.dev>
In-Reply-To: <71452@nixpkgs.nixlore.dev>
References: <71452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71452/commits/56d4a590c891f7f853c4d26c9caa1ac10bd9bd28
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mbedtls/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/libraries/mbedtls/default.nix b/pkgs/development/libraries/mbedtls/default.nix
index a06d082b2269..f8d9adc92340 100644
--- a/pkgs/development/libraries/mbedtls/default.nix
+++ b/pkgs/development/libraries/mbedtls/default.nix
@@ -1,5 +1,6 @@
 { stdenv
 , fetchFromGitHub
+, fetchpatch
 
 , cmake
 , ninja
@@ -20,6 +21,13 @@ stdenv.mkDerivation rec {
     sha256 = "1mk3xv61wvqqrzd6jnrz8csyfnwwwwpjzywj3fsfy99p51d7wqgw";
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/ARMmbed/mbedtls/commit/33f66ba6fd234114aa37f0209dac031bb2870a9b.patch";
+      sha256 = "0rvmiyvb8i2xqkjbaya1w88grin20a3rzz9vbi23xvxvqzy4925s";
+    })
+  ];
+
   nativeBuildInputs = [ cmake ninja perl python ];
 
   postConfigure = stdenv.lib.optionals enableThreading ''
