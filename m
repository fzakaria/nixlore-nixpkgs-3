From: "dnaq" <dnaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildRustCrate: fix erroneously hard-coded sourcePath
Date: Thu, 27 Feb 2020 19:18:36 +0000
Message-ID: <81203.patch.d55734b921d6@nixpkgs.nixlore.dev>
In-Reply-To: <81203@nixpkgs.nixlore.dev>
References: <81203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81203/commits/d55734b921d6bc7f17c3fdde83b0a7267b4217ad
X-GitHub-Login: dnaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using the new cargo fetcher dependencies are validated against the
lockfile in the source project. Unfortunately the code that does the
validation assumes that the source of the package is in the `source`
directory, which it doesn't have to be. This breaks any package that
keeps its source in another directory.

The fix is to use `$sourceRoot` instead of `source`.
---
 pkgs/build-support/rust/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
index 3fdfc0636f94..7abf9f9cb271 100644
--- a/pkgs/build-support/rust/default.nix
+++ b/pkgs/build-support/rust/default.nix
@@ -115,7 +115,7 @@ stdenv.mkDerivation (filteredArgs // {
 
     export RUST_LOG=${logLevel}
   '' + stdenv.lib.optionalString validateCargoDeps ''
-    if ! diff source/Cargo.lock $cargoDepsCopy/Cargo.lock ; then
+    if ! diff $sourceRoot/Cargo.lock $cargoDepsCopy/Cargo.lock ; then
       echo
       echo "ERROR: cargoSha256 is out of date"
       echo
