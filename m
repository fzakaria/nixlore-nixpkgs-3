From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] fetchurl: inherit lib functions into global scope
Date: Mon, 11 May 2026 20:14:55 +0000
Message-ID: <519141.patch.be500fc18574@nixpkgs.nixlore.dev>
In-Reply-To: <519141@nixpkgs.nixlore.dev>
References: <519141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519141/commits/be500fc185740fab3ff4dd6a956760f75f89e73b
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchurl/default.nix | 41 +++++++++++++------------
 1 file changed, 22 insertions(+), 19 deletions(-)

diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
index 19aa80517f38..e33d391730cb 100644
--- a/pkgs/build-support/fetchurl/default.nix
+++ b/pkgs/build-support/fetchurl/default.nix
@@ -9,18 +9,22 @@
 
 let
   defaultNativeBuildInputs = [ curl ];
+
   inherit (lib)
+    attrNames
     concatMap
+    concatMapStringsSep
     elemAt
+    extendMkDerivation
     fakeHash
     fakeSha256
     fakeSha512
     filter
+    genAttrs
     hasPrefix
     head
     isList
     isString
-    length
     mapAttrs'
     match
     nameValuePair
@@ -28,6 +32,9 @@ let
     toShellVars
     warn
     ;
+  inherit (lib.fetchers) proxyImpureEnvVars;
+  inherit (lib.generators) toPretty;
+  inherit (lib.strings) escapeNixString;
   nixpkgsVersion = lib.trivial.release;
 
   mirrors = import ./mirrors.nix // {
@@ -48,12 +55,12 @@ let
 
   # Names of the master sites that are mirrored (i.e., "sourceforge",
   # "gnu", etc.).
-  sites = builtins.attrNames mirrors;
+  sites = attrNames mirrors;
 
   # partially applied set of functions for each hash type
   # this is indexed into with a prefix to avoid re-calling hasPrefix, since it
   # takes advantage of partial application for performance reasons
-  hasAlgoPrefix = lib.genAttrs [ "sha256" "sha1" "sha512" ] hasPrefix;
+  hasAlgoPrefix = genAttrs [ "sha256" "sha1" "sha512" ] hasPrefix;
 
   matchColonInfix = match ".*:.*";
   splitOnColon = match "([^:]+)[:](.*)";
@@ -112,7 +119,7 @@ let
       if u == [ ] then throw "urls is empty after rewriteURL (was ${toString urls})" else u;
 
   impureEnvVars =
-    lib.fetchers.proxyImpureEnvVars
+    proxyImpureEnvVars
     ++ [
       # This variable allows the user to pass additional options to curl
       "NIX_CURL_FLAGS"
@@ -129,7 +136,7 @@ let
 
 in
 
-lib.extendMkDerivation {
+extendMkDerivation {
   constructDrv = stdenvNoCC.mkDerivation;
 
   excludeDrvArgNames = [
@@ -228,13 +235,11 @@ lib.extendMkDerivation {
     let
       urls_ = rewriteAllUrls (
         if urls == [ ] && url != "" then
-          (
-            if isString url then [ url ] else throw "`url` is not a string: ${lib.generators.toPretty { } urls}"
-          )
+          (if isString url then [ url ] else throw "`url` is not a string: ${toPretty { } urls}")
         else if urls != [ ] && url == "" then
-          (if isList urls then urls else throw "`urls` is not a list: ${lib.generators.toPretty { } urls}")
+          (if isList urls then urls else throw "`urls` is not a list: ${toPretty { } urls}")
         else
-          throw "fetchurl requires either `url` or `urls` to be set: ${lib.generators.toPretty { } args}"
+          throw "fetchurl requires either `url` or `urls` to be set: ${toPretty { } args}"
       );
 
       # If any hash is set, ensure all the others aren't set. Make sure that each
@@ -254,7 +259,7 @@ lib.extendMkDerivation {
           if outputHashAlgo != "" then
             { inherit outputHashAlgo outputHash; }
           else
-            throw "fetchurl was passed outputHash without outputHashAlgo: ${lib.generators.toPretty { } urls_}"
+            throw "fetchurl was passed outputHash without outputHashAlgo: ${toPretty { } urls_}"
         else if sha512 != "" && (hash == "" && outputHash == "" && sha1 == "" && sha256 == "") then
           {
             outputHashAlgo = "sha512";
@@ -274,14 +279,14 @@ lib.extendMkDerivation {
             sha512
           ] != [ ]
         then
-          throw "multiple hashes passed to fetchurl: ${lib.generators.toPretty { } urls_}"
+          throw "multiple hashes passed to fetchurl: ${toPretty { } urls_}"
         else if cacert != null then
           {
             outputHashAlgo = null;
             outputHash = fakeHash;
           }
         else
-          throw "fetchurl requires a hash for fixed-output derivation: ${lib.generators.toPretty { } urls_}";
+          throw "fetchurl requires a hash for fixed-output derivation: ${toPretty { } urls_}";
 
       finalHashHasColon = matchColonInfix finalAttrs.hash != null;
       finalHashColonMatch = splitOnColon finalAttrs.hash;
@@ -357,12 +362,10 @@ lib.extendMkDerivation {
         if isList curlOpts then
           warn (
             let
-              url = toString (builtins.head urls_);
-              curlOptsRepresentation = lib.generators.toPretty { multiline = false; } curlOpts;
-              curlOptsAsStringRepresentation = lib.strings.escapeNixString (toString curlOpts);
-              curlOptsListElementsRepresentation =
-                lib.concatMapStringsSep " " lib.strings.escapeNixString
-                  curlOpts;
+              url = toString (head urls_);
+              curlOptsRepresentation = toPretty { multiline = false; } curlOpts;
+              curlOptsAsStringRepresentation = escapeNixString (toString curlOpts);
+              curlOptsListElementsRepresentation = concatMapStringsSep " " escapeNixString curlOpts;
             in
             ''
               fetchurl for ${url}: curlOpts is a list (${curlOptsRepresentation}), which is not supported anymore.
