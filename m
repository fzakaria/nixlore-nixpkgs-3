From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] fetchurl: use Software Heritage as a content addressable mirror
Date: Fri, 11 Jan 2019 00:20:46 +0000
Message-ID: <53787.patch.bfa6b6bc7f86@nixpkgs.nixlore.dev>
In-Reply-To: <53787@nixpkgs.nixlore.dev>
References: <53787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53787/commits/bfa6b6bc7f8647a1a066835bf4c4dd74e214fc53
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchurl/builder.sh  | 3 ++-
 pkgs/build-support/fetchurl/default.nix | 5 ++++-
 pkgs/build-support/fetchurl/mirrors.nix | 5 ++++-
 3 files changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/fetchurl/builder.sh b/pkgs/build-support/fetchurl/builder.sh
index e93c98419a67..b3b11ba162d4 100644
--- a/pkgs/build-support/fetchurl/builder.sh
+++ b/pkgs/build-support/fetchurl/builder.sh
@@ -69,7 +69,8 @@ tryHashedMirrors() {
     fi
 
     for mirror in $hashedMirrors; do
-        url="$mirror/$outputHashAlgo/$outputHash"
+        outputHash_base16="$(nix-hash --to-base16 --type "$outputHashAlgo" "$outputHash")"
+        url="$(echo -n "$mirror" | sed -e "s/@outputHashAlgo@/$outputHashAlgo/g" -e "s/@outputHash@/$outputHash/g" -e "s/@outputHash_base16@/$outputHash_base16/g")"
         if "${curl[@]}" --retry 0 --connect-timeout "${NIX_CONNECT_TIMEOUT:-15}" \
             --fail --silent --show-error --head "$url" \
             --write-out "%{http_code}" --output /dev/null > code 2> log; then
diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
index a0c48468dfac..35667259a974 100644
--- a/pkgs/build-support/fetchurl/default.nix
+++ b/pkgs/build-support/fetchurl/default.nix
@@ -2,6 +2,9 @@
 
 let
 
+  # needed for nix-hash
+  inherit (import (builtins.fetchTarball https://github.com/NixOS/nixpkgs/archive/18.09.tar.gz) {}) nix;
+
   mirrors = import ./mirrors.nix;
 
   # Write the list of mirrors to a file that we can reuse between
@@ -123,7 +126,7 @@ stdenvNoCC.mkDerivation {
 
   builder = ./builder.sh;
 
-  nativeBuildInputs = [ curl ];
+  nativeBuildInputs = [ curl nix ];
 
   urls = urls_;
 
diff --git a/pkgs/build-support/fetchurl/mirrors.nix b/pkgs/build-support/fetchurl/mirrors.nix
index 4e8b0aa99a8f..647cbfc6456b 100644
--- a/pkgs/build-support/fetchurl/mirrors.nix
+++ b/pkgs/build-support/fetchurl/mirrors.nix
@@ -2,7 +2,10 @@
 
   # Content-addressable Nix mirrors.
   hashedMirrors = [
-    "http://tarballs.nixos.org"
+    "http://tarballs.nixos.org/@outputHashAlgo@/@outputHash@"
+
+    # sha1 and sha256 can work
+    "https://archive.softwareheritage.org/api/1/content/@outputHashAlgo@:@outputHash_base16@/raw/"
   ];
 
   # Mirrors for mirror://site/filename URIs, where "site" is
