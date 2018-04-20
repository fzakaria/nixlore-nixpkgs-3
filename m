From: "Silvan Mosberger" <infinisil@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pijul: 0.8.0 -> 0.10.0
Date: Fri, 20 Apr 2018 22:23:40 +0000
Message-ID: <39287.patch.30170374cd97@nixpkgs.nixlore.dev>
In-Reply-To: <39287@nixpkgs.nixlore.dev>
References: <39287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39287/commits/30170374cd97de48acbf2d56bdad8194adf25c70
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/pijul/default.nix      | 28 ++++++++++++-------
 1 file changed, 18 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/version-management/pijul/default.nix b/pkgs/applications/version-management/pijul/default.nix
index 1a8fe6f5fe5c..e2d6dad832ef 100644
--- a/pkgs/applications/version-management/pijul/default.nix
+++ b/pkgs/applications/version-management/pijul/default.nix
@@ -1,24 +1,32 @@
-{ stdenv, fetchurl, rustPlatform, darwin }:
+{ stdenv, fetchCrate, rustPlatform, darwin, cargo, pkgconfig, libsodium, openssl }:
 
 with rustPlatform;
 
 buildRustPackage rec {
   name = "pijul-${version}";
-  version = "0.8.0";
-
-  src = fetchurl {
-    url = "https://pijul.org/releases/${name}.tar.gz";
-    sha256 = "00pi03yp2bgnjpsz2hgaapxfw2i4idbjqc88cagpvn4yr1612wqx";
+  version = "0.10.0";
+
+  src = fetchCrate {
+    crateName = "pijul";
+    version = version;
+    sha256 = "1qmbqk0jnwih97mdshlr89lmvh4crazpysq20xz53nb8ynpwppvy";
+    extraPostFetch = ''
+      cd $out
+      export CARGO_HOME=$(mktemp -d cargo-home.XXX)
+      ${cargo}/bin/cargo update
+    '';
   };
 
-  sourceRoot = "${name}/pijul";
-
-  buildInputs = stdenv.lib.optionals stdenv.isDarwin
+  buildInputs = [
+    pkgconfig
+    libsodium
+    openssl
+  ] ++ stdenv.lib.optionals stdenv.isDarwin
     (with darwin.apple_sdk.frameworks; [ Security ]);
 
   doCheck = false;
 
-  cargoSha256 = "1cnr08qbpia3336l37k1jli20d7kwnrw2gys8s9mg271cb4vdx03";
+  cargoSha256 = "0axj11qmra087k980agyy3mflans7cqs5jcsy03ygmj0xzin0hjz";
 
   meta = with stdenv.lib; {
     description = "A distributed version control system";
