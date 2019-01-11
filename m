From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] fetchurl: implement hash conversion in bash
Date: Fri, 11 Jan 2019 00:20:47 +0000
Message-ID: <53787.patch.a73b14c8e140@nixpkgs.nixlore.dev>
In-Reply-To: <53787@nixpkgs.nixlore.dev>
References: <53787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53787/commits/a73b14c8e1405985703958c2fb6342dad11bd080
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchurl/builder.sh  | 13 ++++++++++++-
 pkgs/build-support/fetchurl/default.nix |  5 +----
 2 files changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/build-support/fetchurl/builder.sh b/pkgs/build-support/fetchurl/builder.sh
index b3b11ba162d4..03fd6aa46e71 100644
--- a/pkgs/build-support/fetchurl/builder.sh
+++ b/pkgs/build-support/fetchurl/builder.sh
@@ -63,13 +63,24 @@ finish() {
 }
 
 
+function base32to16() {
+    base32="$1"
+    base16=`echo -n "${outputHash}0===" | tr "0123456789abcdfghijklmnpqrsvwxyz" "ABCDEFGHIJKLMNOPQRSTUVWXYZ234567" | base32 -d | od -t x1 -w33 -An | tr -d ' '`
+
+    for i in `seq 64 -2 1`; do
+        echo -n "$base16" | cut -b $i-`expr $i + 1` | tr -d '\r\n' | dd conv=lcase 2>/dev/null
+    done
+}
+
+
 tryHashedMirrors() {
     if test -n "$NIX_HASHED_MIRRORS"; then
         hashedMirrors="$NIX_HASHED_MIRRORS"
     fi
 
     for mirror in $hashedMirrors; do
-        outputHash_base16="$(nix-hash --to-base16 --type "$outputHashAlgo" "$outputHash")"
+        # TODO: detect hash format
+        outputHash_base16="$(base32to16 "$outputHash")"
         url="$(echo -n "$mirror" | sed -e "s/@outputHashAlgo@/$outputHashAlgo/g" -e "s/@outputHash@/$outputHash/g" -e "s/@outputHash_base16@/$outputHash_base16/g")"
         if "${curl[@]}" --retry 0 --connect-timeout "${NIX_CONNECT_TIMEOUT:-15}" \
             --fail --silent --show-error --head "$url" \
diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
index 35667259a974..a0c48468dfac 100644
--- a/pkgs/build-support/fetchurl/default.nix
+++ b/pkgs/build-support/fetchurl/default.nix
@@ -2,9 +2,6 @@
 
 let
 
-  # needed for nix-hash
-  inherit (import (builtins.fetchTarball https://github.com/NixOS/nixpkgs/archive/18.09.tar.gz) {}) nix;
-
   mirrors = import ./mirrors.nix;
 
   # Write the list of mirrors to a file that we can reuse between
@@ -126,7 +123,7 @@ stdenvNoCC.mkDerivation {
 
   builder = ./builder.sh;
 
-  nativeBuildInputs = [ curl nix ];
+  nativeBuildInputs = [ curl ];
 
   urls = urls_;
 
