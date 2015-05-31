From: "William A. Kennington III" <william@wkennington.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] fetchurl: Add ssl verification support and require by default
Date: Sun, 31 May 2015 02:38:58 +0000
Message-ID: <8082.patch.8b81646731e4@nixpkgs.nixlore.dev>
In-Reply-To: <8082@nixpkgs.nixlore.dev>
References: <8082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8082/commits/8b81646731e476544c5de9a09ba3907a3c3ee2bd
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you are a direct user of fetchurl, you are encouraged to implement
support for adding a default set of certificates for ssl verification.
This can be done by providing the nss cacert ca-bundle.crt.
---
 pkgs/build-support/fetchurl/builder.sh  | 2 +-
 pkgs/build-support/fetchurl/default.nix | 6 +++++-
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/fetchurl/builder.sh b/pkgs/build-support/fetchurl/builder.sh
index 66792229585a..a3f19cb74ea3 100644
--- a/pkgs/build-support/fetchurl/builder.sh
+++ b/pkgs/build-support/fetchurl/builder.sh
@@ -12,7 +12,7 @@ curl="curl \
  --retry 3
  --disable-epsv \
  --cookie-jar cookies \
- --insecure \
+ $INSECURE_FLAG \
  $curlOpts \
  $NIX_CURL_FLAGS"
 
diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
index b1dc6e7be31b..9763946a75b0 100644
--- a/pkgs/build-support/fetchurl/default.nix
+++ b/pkgs/build-support/fetchurl/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, curl }: # Note that `curl' may be `null', in case of the native stdenv.
+{ stdenv, curl, ca_cert_file ? null, insecure ? false }: # Note that `curl' may be `null', in case of the native stdenv.
 
 let
 
@@ -104,6 +104,10 @@ if (!hasHash) then throw "Specify hash for fetchurl fixed-output derivation: ${s
 
   buildInputs = [ curl ];
 
+  SSL_CERT_FILE = ca_cert_file;
+
+  INSECURE_FLAG = if insecure then "--insecure" else "";
+
   urls = urls_;
 
   # If set, prefer the content-addressable mirrors
