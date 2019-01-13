From: "Yegor Timoshenko" <yegortimoshenko@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] fetchurl: support SRI hashes
Date: Sun, 13 Jan 2019 15:33:00 +0000
Message-ID: <53879.patch.6494d9c8c075@nixpkgs.nixlore.dev>
In-Reply-To: <53879@nixpkgs.nixlore.dev>
References: <53879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53879/commits/6494d9c8c075fd89b01334a528d4637d55b2a1e0
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchurl/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
index 5f0c1384c79e..cbc5990ffae9 100644
--- a/pkgs/build-support/fetchurl/default.nix
+++ b/pkgs/build-support/fetchurl/default.nix
@@ -102,13 +102,14 @@ let
   hash_ =
     if md5 != "" then throw "fetchurl does not support md5 anymore, please use sha256 or sha512"
     else if (outputHash != "" && outputHashAlgo != "") then { inherit outputHashAlgo outputHash; }
+    else if (outputHash != "") then { inherit outputHash; }
     else if sha512 != "" then { outputHashAlgo = "sha512"; outputHash = sha512; }
     else if sha256 != "" then { outputHashAlgo = "sha256"; outputHash = sha256; }
     else if sha1   != "" then { outputHashAlgo = "sha1";   outputHash = sha1; }
     else throw "fetchurl requires a hash for fixed-output derivation: ${lib.concatStringsSep ", " urls_}";
 in
 
-stdenvNoCC.mkDerivation {
+stdenvNoCC.mkDerivation (hash_ // {
   name =
     if showURLs then "urls"
     else if name != "" then name
@@ -124,9 +125,6 @@ stdenvNoCC.mkDerivation {
   # (http://tarballs.nixos.org) over the original URLs.
   preferHashedMirrors = true;
 
-  # New-style output content requirements.
-  inherit (hash_) outputHashAlgo outputHash;
-
   outputHashMode = if (recursiveHash || executable) then "recursive" else "flat";
 
   inherit curlOpts showURLs mirrorsFile postFetch downloadToTemp executable;
@@ -146,4 +144,4 @@ stdenvNoCC.mkDerivation {
 
   inherit meta;
   inherit passthru;
-}
+})
