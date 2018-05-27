From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] use builtin:fetchurl where possible
Date: Sun, 27 May 2018 18:39:52 +0000
Message-ID: <41147.patch.803fefa4cf4c@nixpkgs.nixlore.dev>
In-Reply-To: <41147@nixpkgs.nixlore.dev>
References: <41147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41147/commits/803fefa4cf4ccdacaa73a01ad18ce820bd5b0053
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchurl/curl.nix    | 149 ++++++++++++++++++++++++
 pkgs/build-support/fetchurl/default.nix | 110 ++++-------------
 pkgs/stdenv/darwin/default.nix          |   2 +-
 pkgs/stdenv/freebsd/default.nix         |   2 +-
 pkgs/stdenv/native/default.nix          |   2 +-
 pkgs/top-level/all-packages.nix         |   8 +-
 6 files changed, 182 insertions(+), 91 deletions(-)
 create mode 100644 pkgs/build-support/fetchurl/curl.nix

diff --git a/pkgs/build-support/fetchurl/curl.nix b/pkgs/build-support/fetchurl/curl.nix
new file mode 100644
index 000000000000..0bf529caa75e
--- /dev/null
+++ b/pkgs/build-support/fetchurl/curl.nix
@@ -0,0 +1,149 @@
+{ lib, stdenvNoCC, curl }: # Note that `curl' may be `null', in case of the native stdenvNoCC.
+
+let
+
+  mirrors = import ./mirrors.nix;
+
+  # Write the list of mirrors to a file that we can reuse between
+  # fetchurl instantiations, instead of passing the mirrors to
+  # fetchurl instantiations via environment variables.  This makes the
+  # resulting store derivations (.drv files) much smaller, which in
+  # turn makes nix-env/nix-instantiate faster.
+  mirrorsFile =
+    stdenvNoCC.mkDerivation ({
+      name = "mirrors-list";
+      builder = ./write-mirror-list.sh;
+      preferLocalBuild = true;
+    } // mirrors);
+
+  # Names of the master sites that are mirrored (i.e., "sourceforge",
+  # "gnu", etc.).
+  sites = builtins.attrNames mirrors;
+
+  impureEnvVars = lib.fetchers.proxyImpureEnvVars ++ [
+    # This variable allows the user to pass additional options to curl
+    "NIX_CURL_FLAGS"
+
+    # This variable allows the user to override hashedMirrors from the
+    # command-line.
+    "NIX_HASHED_MIRRORS"
+
+    # This variable allows overriding the timeout for connecting to
+    # the hashed mirrors.
+    "NIX_CONNECT_TIMEOUT"
+  ] ++ (map (site: "NIX_MIRRORS_${site}") sites);
+
+in
+
+{ # URL to fetch.
+  url ? ""
+
+, # Alternatively, a list of URLs specifying alternative download
+  # locations.  They are tried in order.
+  urls ? []
+
+, # Additional curl options needed for the download to succeed.
+  curlOpts ? ""
+
+, # Name of the file.  If empty, use the basename of `url' (or of the
+  # first element of `urls').
+  name ? ""
+
+  # Different ways of specifying the hash.
+, outputHash ? ""
+, outputHashAlgo ? ""
+, md5 ? ""
+, sha1 ? ""
+, sha256 ? ""
+, sha512 ? ""
+
+, recursiveHash ? false
+
+, # Shell code to build a netrc file for BASIC auth
+  netrcPhase ? null
+
+, # Impure env vars (http://nixos.org/nix/manual/#sec-advanced-attributes)
+  # needed for netrcPhase
+  netrcImpureEnvVars ? []
+
+, # Shell code executed after the file has been fetched
+  # successfully. This can do things like check or transform the file.
+  postFetch ? ""
+
+, # Whether to download to a temporary path rather than $out. Useful
+  # in conjunction with postFetch. The location of the temporary file
+  # is communicated to postFetch via $downloadedFile.
+  downloadToTemp ? false
+
+, # If true, set executable bit on downloaded file
+  executable ? false
+
+, # If set, don't download the file, but write a list of all possible
+  # URLs (resulting from resolving mirror:// URLs) to $out.
+  showURLs ? false
+
+, # Meta information, if any.
+  meta ? {}
+
+  # Passthru information, if any.
+, passthru ? {}
+}:
+
+assert sha512 != "" -> builtins.compareVersions "1.11" builtins.nixVersion <= 0;
+
+let
+
+  urls_ =
+    if urls != [] && url == "" then
+      (if lib.isList urls then urls
+       else throw "`urls` is not a list")
+    else if urls == [] && url != "" then [url]
+    else throw "fetchurl requires either `url` or `urls` to be set";
+
+  hash_ =
+    if md5 != "" then throw "fetchurl does not support md5 anymore, please use sha256 or sha512"
+    else if (outputHash != "" && outputHashAlgo != "") then { inherit outputHashAlgo outputHash; }
+    else if sha512 != "" then { outputHashAlgo = "sha512"; outputHash = sha512; }
+    else if sha256 != "" then { outputHashAlgo = "sha256"; outputHash = sha256; }
+    else if sha1   != "" then { outputHashAlgo = "sha1";   outputHash = sha1; }
+    else throw "fetchurl requires a hash for fixed-output derivation: ${lib.concatStringsSep ", " urls_}";
+
+in
+
+stdenvNoCC.mkDerivation {
+  name =
+    if showURLs then "urls"
+    else if name != "" then name
+    else baseNameOf (toString (builtins.head urls_));
+
+  builder = ./builder.sh;
+
+  nativeBuildInputs = [ curl ];
+
+  urls = urls_;
+
+  # If set, prefer the content-addressable mirrors
+  # (http://tarballs.nixos.org) over the original URLs.
+  preferHashedMirrors = true;
+
+  # New-style output content requirements.
+  inherit (hash_) outputHashAlgo outputHash;
+
+  outputHashMode = if (recursiveHash || executable) then "recursive" else "flat";
+
+  inherit curlOpts showURLs mirrorsFile postFetch downloadToTemp executable;
+
+  impureEnvVars = impureEnvVars ++ netrcImpureEnvVars;
+
+  # Doing the download on a remote machine just duplicates network
+  # traffic, so don't do that.
+  preferLocalBuild = true;
+
+  postHook = if netrcPhase == null then null else ''
+    ${netrcPhase}
+    curlOpts="$curlOpts --netrc-file $PWD/netrc"
+  '';
+
+  inherit meta;
+  inherit passthru;
+}
diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
index 0bf529caa75e..d04907b70f4d 100644
--- a/pkgs/build-support/fetchurl/default.nix
+++ b/pkgs/build-support/fetchurl/default.nix
@@ -1,40 +1,4 @@
-{ lib, stdenvNoCC, curl }: # Note that `curl' may be `null', in case of the native stdenvNoCC.
-
-let
-
-  mirrors = import ./mirrors.nix;
-
-  # Write the list of mirrors to a file that we can reuse between
-  # fetchurl instantiations, instead of passing the mirrors to
-  # fetchurl instantiations via environment variables.  This makes the
-  # resulting store derivations (.drv files) much smaller, which in
-  # turn makes nix-env/nix-instantiate faster.
-  mirrorsFile =
-    stdenvNoCC.mkDerivation ({
-      name = "mirrors-list";
-      builder = ./write-mirror-list.sh;
-      preferLocalBuild = true;
-    } // mirrors);
-
-  # Names of the master sites that are mirrored (i.e., "sourceforge",
-  # "gnu", etc.).
-  sites = builtins.attrNames mirrors;
-
-  impureEnvVars = lib.fetchers.proxyImpureEnvVars ++ [
-    # This variable allows the user to pass additional options to curl
-    "NIX_CURL_FLAGS"
-
-    # This variable allows the user to override hashedMirrors from the
-    # command-line.
-    "NIX_HASHED_MIRRORS"
-
-    # This variable allows overriding the timeout for connecting to
-    # the hashed mirrors.
-    "NIX_CONNECT_TIMEOUT"
-  ] ++ (map (site: "NIX_MIRRORS_${site}") sites);
-
-in
-
+{ system, lib, fetchurlCurl }:
 { # URL to fetch.
   url ? ""
 
@@ -87,63 +51,37 @@ in
 
   # Passthru information, if any.
 , passthru ? {}
-}:
-
-assert sha512 != "" -> builtins.compareVersions "1.11" builtins.nixVersion <= 0;
-
+} @ args:
+# Fallback to fetchurlCurl when arguments are used that are not supported by the Nix-builtin fetchurl.
+if curlOpts != "" || netrcPhase != null || postFetch != "" || downloadToTemp || showURLs || urls != [] || (lib.strings.hasPrefix "mirror:" url) then
+  fetchurlCurl args
+else
 let
-
-  urls_ =
-    if urls != [] && url == "" then
-      (if lib.isList urls then urls
-       else throw "`urls` is not a list")
-    else if urls == [] && url != "" then [url]
-    else throw "fetchurl requires either `url` or `urls` to be set";
-
   hash_ =
     if md5 != "" then throw "fetchurl does not support md5 anymore, please use sha256 or sha512"
     else if (outputHash != "" && outputHashAlgo != "") then { inherit outputHashAlgo outputHash; }
     else if sha512 != "" then { outputHashAlgo = "sha512"; outputHash = sha512; }
     else if sha256 != "" then { outputHashAlgo = "sha256"; outputHash = sha256; }
     else if sha1   != "" then { outputHashAlgo = "sha1";   outputHash = sha1; }
-    else throw "fetchurl requires a hash for fixed-output derivation: ${lib.concatStringsSep ", " urls_}";
-
+    else throw "fetchurl requires a hash for fixed-output derivation: ${url}";
+  name_ = baseNameOf (toString url);
 in
-
-stdenvNoCC.mkDerivation {
-  name =
-    if showURLs then "urls"
-    else if name != "" then name
-    else baseNameOf (toString (builtins.head urls_));
-
-  builder = ./builder.sh;
-
-  nativeBuildInputs = [ curl ];
-
-  urls = urls_;
-
-  # If set, prefer the content-addressable mirrors
-  # (http://tarballs.nixos.org) over the original URLs.
-  preferHashedMirrors = true;
-
-  # New-style output content requirements.
+derivation {
+  builder = "builtin:fetchurl";
+  preferLocalBuild = true;
+  impureEnvVars = [
+    # We borrow these environment variables from the caller to allow
+    # easy proxy configuration.  This is impure, but a fixed-output
+    # derivation like fetchurl is allowed to do so since its result is
+    # by definition pure.
+    "http_proxy" "https_proxy" "ftp_proxy" "all_proxy" "no_proxy"
+  ];
+  inherit
+    system
+    url
+    executable;
   inherit (hash_) outputHashAlgo outputHash;
-
   outputHashMode = if (recursiveHash || executable) then "recursive" else "flat";
-
-  inherit curlOpts showURLs mirrorsFile postFetch downloadToTemp executable;
-
-  impureEnvVars = impureEnvVars ++ netrcImpureEnvVars;
-
-  # Doing the download on a remote machine just duplicates network
-  # traffic, so don't do that.
-  preferLocalBuild = true;
-
-  postHook = if netrcPhase == null then null else ''
-    ${netrcPhase}
-    curlOpts="$curlOpts --netrc-file $PWD/netrc"
-  '';
-
-  inherit meta;
-  inherit passthru;
+  urls = [ url ];
+  name = name_;
 }
diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
index 24dc30692fa5..d245f16269d1 100644
--- a/pkgs/stdenv/darwin/default.nix
+++ b/pkgs/stdenv/darwin/default.nix
@@ -120,7 +120,7 @@ in rec {
         '';
         initialPath  = [ bootstrapTools ];
 
-        fetchurlBoot = import ../../build-support/fetchurl {
+        fetchurlBoot = import ../../build-support/fetchurl/curl.nix {
           inherit lib;
           stdenvNoCC = stage0.stdenv;
           curl = bootstrapTools;
diff --git a/pkgs/stdenv/freebsd/default.nix b/pkgs/stdenv/freebsd/default.nix
index b3a6cedad841..385e2b9a17d9 100644
--- a/pkgs/stdenv/freebsd/default.nix
+++ b/pkgs/stdenv/freebsd/default.nix
@@ -28,7 +28,7 @@ let inherit (localSystem) system; in
 
     inherit bootstrapTools;
 
-    fetchurl = import ../../build-support/fetchurl {
+    fetchurl = import ../../build-support/fetchurl/curl.nix {
       inherit lib;
       stdenvNoCC = stdenv;
       curl = bootstrapTools;
diff --git a/pkgs/stdenv/native/default.nix b/pkgs/stdenv/native/default.nix
index 78f7a82d2952..dea9af797aab 100644
--- a/pkgs/stdenv/native/default.nix
+++ b/pkgs/stdenv/native/default.nix
@@ -139,7 +139,7 @@ in
       inherit stdenvNoCC;
     };
 
-    fetchurl = import ../../build-support/fetchurl {
+    fetchurl = import ../../build-support/fetchurl/curl.nix {
       inherit lib stdenvNoCC;
       # Curl should be in /usr/bin or so.
       curl = null;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 34fd1a7672be..160a731118c2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -206,14 +206,18 @@ with pkgs;
 
   fetchhg = callPackage ../build-support/fetchhg { };
 
-  # `fetchurl' downloads a file from the network.
-  fetchurl = import ../build-support/fetchurl {
+  fetchurlCurl = import ../build-support/fetchurl/curl.nix {
     inherit lib stdenvNoCC;
     # On darwin, libkrb5 needs bootstrap_cmds which would require
     # converting many packages to fetchurl_boot to avoid evaluation cycles.
     curl = buildPackages.curl.override (lib.optionalAttrs stdenv.isDarwin { gssSupport = false; });
   };
 
+  # `fetchurl' downloads a file from the network.
+  fetchurl = import ../build-support/fetchurl/default.nix {
+    inherit system lib fetchurlCurl;
+  };
+
   fetchRepoProject = callPackage ../build-support/fetchrepoproject { };
 
   fetchipfs = import ../build-support/fetchipfs {
