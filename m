From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <vcunat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] fetchurl: add code to clean changing stuff from patches
Date: Thu, 08 May 2014 11:14:00 +0000
Message-ID: <2570.patch.e78233dd2a8b@nixpkgs.nixlore.dev>
In-Reply-To: <2570@nixpkgs.nixlore.dev>
References: <2570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2570/commits/e78233dd2a8b16e4519de505c49459c6773e3bf6
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applied to github and cgit -looking URLs by default,
as the changes are likely to change the patches within a few months.
For example see #1983 and http://comments.gmane.org/gmane.linux.distributions.nixos/12815

Now I'm getting the same sha256 for github's *.diff and *.patch :-)
---
 pkgs/build-support/fetchurl/builder.sh  |  4 ++++
 pkgs/build-support/fetchurl/default.nix | 21 +++++++++++++++++++++
 2 files changed, 25 insertions(+)

diff --git a/pkgs/build-support/fetchurl/builder.sh b/pkgs/build-support/fetchurl/builder.sh
index 402fe0cba5b8..0f249e509636 100644
--- a/pkgs/build-support/fetchurl/builder.sh
+++ b/pkgs/build-support/fetchurl/builder.sh
@@ -1,5 +1,6 @@
 source $stdenv/setup
 
+
 source $mirrorsFile
 
 
@@ -31,6 +32,9 @@ tryDownload() {
 
 finish() {
     stopNest
+
+    eval "$maybeCleanPatch"
+
     exit 0
 }
 
diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
index af4a6700153c..c10a50eeed0a 100644
--- a/pkgs/build-support/fetchurl/default.nix
+++ b/pkgs/build-support/fetchurl/default.nix
@@ -38,6 +38,16 @@ let
     "NIX_CONNECT_TIMEOUT"
   ] ++ (map (site: "NIX_MIRRORS_${site}") sites);
 
+  auto-detected-patch = with stdenv.lib; url:
+    let url2 = removePrefix "http://" (removePrefix "https://" url);
+    in  ( hasPrefix "github.com" url2
+          && (hasSuffix ".diff" url2 || hasSuffix ".patch" url2)
+        ) || (
+          hasPrefix "cgit." url2
+          && ("patch" == (builtins.elemAt (reverseList (splitString "/" url2)) 1))
+                        #^ next-to-last part of the URL is "/patch/"
+        );
+
 in
 
 { # URL to fetch.
@@ -64,6 +74,9 @@ in
 , # If set, don't download the file, but write a list of all possible
   # URLs (resulting from resolving mirror:// URLs) to $out.
   showURLs ? false
+
+  # set for patches to clean useless changing parts, true for github and cgit url
+, cleanPatch ? (auto-detected-patch url)
 }:
 
 assert builtins.isList urls;
@@ -106,4 +119,12 @@ stdenv.mkDerivation {
   # Doing the download on a remote machine just duplicates network
   # traffic, so don't do that.
   preferLocalBuild = true;
+
+  # The following sed commands are a bit crazy, I know
+  maybeCleanPatch = stdenv.lib.optionalString cleanPatch ''
+    echo "Cleaning the patch"
+    sed -e '/^[^-+ @]/d; 0,/^---[ \t]/s/^[^-].*//; /^--[- ]\?$/d; /^$/d' \
+      -e 's/^\(@@[^@]*@@\).*$/\1/; s/^\(\(---\|+++\) [^ \t]*\).*$/\1/' \
+      -i "$out"
+  '';
 }
