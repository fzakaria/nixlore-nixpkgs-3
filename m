From: "Uli Baum" <xeji@cat3.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] tor-browser-bundle-bin: verify tarball signatures
Date: Sun, 08 Jul 2018 21:23:54 +0000
Message-ID: <43233.patch.403e8a156047@nixpkgs.nixlore.dev>
In-Reply-To: <43233@nixpkgs.nixlore.dev>
References: <43233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43233/commits/403e8a1560473a7de5d4d93ebe1701295d8b64d7
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tor-browser-bundle-bin/default.nix        | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix b/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix
index de6766709131..f08dfa85f0fd 100644
--- a/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix
+++ b/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix
@@ -1,5 +1,7 @@
 { stdenv
 , fetchurl
+, fetchpgpkey
+, verifySignatureHook
 , makeDesktopItem
 
 # Common run-time dependencies
@@ -119,6 +121,18 @@ let
       sha256 = "1s0k82ch7ypjyc5k5rb4skb9ylnp7b9ipvf8gb7pdhb8m4zjk461";
     };
   };
+
+  srcSignatures = {
+    "x86_64-linux" = fetchurl {
+      url = "https://dist.torproject.org/torbrowser/${version}/tor-browser-linux64-${version}_${lang}.tar.xz.asc";
+      sha256 = "008r1k3cpwjnvmyywwr3m3rl9bqmynasbzrrzm4kplaisqfg9wkn";
+    };
+
+    "i686-linux" = fetchurl {
+      url = "https://dist.torproject.org/torbrowser/${version}/tor-browser-linux32-${version}_${lang}.tar.xz.asc";
+      sha256 = "000binc825nmapwi255g511yva9mrxlqygj4b1kfk36clmnim5zm";
+    };
+  };
 in
 
 stdenv.mkDerivation rec {
@@ -126,6 +140,15 @@ stdenv.mkDerivation rec {
   inherit version;
 
   src = srcs."${stdenv.system}" or (throw "unsupported system: ${stdenv.system}");
+  srcSignature = srcSignatures."${stdenv.system}" or (throw "unsupported system: ${stdenv.system}");
+
+  signaturePublicKey = fetchpgpkey {
+    url = https://sks-keyservers.net/pks/lookup?op=get&search=0x4E2C6E8793298290;
+    sha256 = "0lnms0cixpqirphp3wkd6dqfxzm3yhs8d3xsaf1a9rmh839r4xi5";
+    fingerprint = "EF6E286DDA85EA2A4BA7DE684E2C6E8793298290";
+  };
+
+  nativeBuildInputs = [ verifySignatureHook ];
 
   preferLocalBuild = true;
   allowSubstitutes = false;
@@ -146,6 +169,7 @@ stdenv.mkDerivation rec {
     interp=$(< $NIX_CC/nix-support/dynamic-linker)
 
     # Unpack & enter
+    verifySrcSignature
     mkdir -p "$TBB_IN_STORE"
     tar xf "${src}" -C "$TBB_IN_STORE" --strip-components=2
     pushd "$TBB_IN_STORE"
