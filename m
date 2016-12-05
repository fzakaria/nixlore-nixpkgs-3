From: "Daniel Brockman" <daniel@brockman.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo: set CURL_CA_BUNDLE
Date: Mon, 05 Dec 2016 13:07:05 +0000
Message-ID: <20924.patch.46393f95d084@nixpkgs.nixlore.dev>
In-Reply-To: <20924@nixpkgs.nixlore.dev>
References: <20924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20924/commits/46393f95d0845a9d43c1a53b0eb842e06466dd6a
X-GitHub-Login: dbrock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/rust/cargo.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/rust/cargo.nix b/pkgs/development/compilers/rust/cargo.nix
index 537764ebca2b..2771eacb405c 100644
--- a/pkgs/development/compilers/rust/cargo.nix
+++ b/pkgs/development/compilers/rust/cargo.nix
@@ -49,6 +49,7 @@ rustPlatform.buildRustPackage rec {
       --suffix PATH : "${rustc}/bin" \
       --set CARGO_HTTP_CAINFO "${cacert}/etc/ssl/certs/ca-bundle.crt" \
       --set SSL_CERT_FILE "${cacert}/etc/ssl/certs/ca-bundle.crt" \
+      --set CURL_CA_BUNDLE "${cacert}/etc/ssl/certs/ca-bundle.crt" \
       ${stdenv.lib.optionalString stdenv.isDarwin ''--suffix DYLD_LIBRARY_PATH : "${rustc}/lib"''}
   '';
 
