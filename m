From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] fetchurl: fix for structured attrs
Date: Sun, 27 Oct 2019 10:49:28 +0000
Message-ID: <72074.patch.64b344d7c94c@nixpkgs.nixlore.dev>
In-Reply-To: <72074@nixpkgs.nixlore.dev>
References: <72074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72074/commits/64b344d7c94c2f3b24235d8e774b6eb240969847
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchurl/builder.sh  | 18 ++++++++++--------
 pkgs/build-support/fetchurl/default.nix |  2 +-
 2 files changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/build-support/fetchurl/builder.sh b/pkgs/build-support/fetchurl/builder.sh
index 74fdc320835f..8b983615f1ad 100644
--- a/pkgs/build-support/fetchurl/builder.sh
+++ b/pkgs/build-support/fetchurl/builder.sh
@@ -1,3 +1,5 @@
+source .attrs.sh
+
 source $stdenv/setup
 
 source $mirrorsFile
@@ -17,7 +19,7 @@ curl=(
     --cookie-jar cookies
     --insecure
     --user-agent "curl/$curlVersion Nixpkgs/$nixpkgsVersion"
-    $curlOpts
+    "${curlOpts[@]}"
     $NIX_CURL_FLAGS
 )
 
@@ -85,10 +87,10 @@ tryHashedMirrors() {
 # URL list may contain ?. No glob expansion for that, please
 set -o noglob
 
-urls2=
-for url in $urls; do
+declare -a urls2
+for url in "${urls[@]}"; do
     if test "${url:0:9}" != "mirror://"; then
-        urls2="$urls2 $url"
+        urls2+=("$url")
     else
         url2="${url:9}"; echo "${url2/\// }" > split; read site fileName < split
         #varName="mirror_$site"
@@ -103,18 +105,18 @@ for url in $urls; do
             if test -n "${!varName}"; then mirrors="${!varName}"; fi
 
             for url3 in $mirrors; do
-                urls2="$urls2 $url3$fileName";
+                urls2+=("$url3$fileName")
             done
         fi
     fi
 done
-urls="$urls2"
+urls=("${urls2[@]}")
 
 # Restore globbing settings
 set +o noglob
 
 if test -n "$showURLs"; then
-    echo "$urls" > $out
+    echo "${urls[@]}" > $out
     exit 0
 fi
 
@@ -126,7 +128,7 @@ fi
 set -o noglob
 
 success=
-for url in $urls; do
+for url in "${urls[@]}"; do
     if [ -z "$postFetch" ]; then
        case "$url" in
            https://github.com/*/archive/*)
diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
index 00215efd7527..375dacfa9595 100644
--- a/pkgs/build-support/fetchurl/default.nix
+++ b/pkgs/build-support/fetchurl/default.nix
@@ -44,7 +44,7 @@ in
   urls ? []
 
 , # Additional curl options needed for the download to succeed.
-  curlOpts ? ""
+  curlOpts ? []
 
 , # Name of the file.  If empty, use the basename of `url' (or of the
   # first element of `urls').
