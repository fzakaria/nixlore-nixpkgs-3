From: "BUGL Benjamin / EVVA Wien" <b.bugl@evva.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fetchurl: Add resumable flag
Date: Tue, 17 Nov 2026 13:01:46 +0000
Message-ID: <589505.patch.4b6d66e037ff@nixpkgs.nixlore.dev>
In-Reply-To: <589505@nixpkgs.nixlore.dev>
References: <589505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589505/commits/4b6d66e037ffe6ebc5fbd6237185704c887d1b30
X-GitHub-Login: benjaminbugl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261117130146.dE5Q2lz22ej3lqpH5xnzvIPCWEiuHbR7284d3qhaMjg@z>

---
 pkgs/build-support/fetchurl/builder.sh  | 7 +++++--
 pkgs/build-support/fetchurl/default.nix | 4 ++++
 2 files changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/fetchurl/builder.sh b/pkgs/build-support/fetchurl/builder.sh
index 9a5a8e2f7987..44edcbc049fc 100644
--- a/pkgs/build-support/fetchurl/builder.sh
+++ b/pkgs/build-support/fetchurl/builder.sh
@@ -27,12 +27,15 @@ curl=(
     --max-redirs 20
     --retry 3
     --retry-all-errors
-    --continue-at -
     --disable-epsv
     --cookie-jar cookies
     --user-agent "curl/$curlVersion Nixpkgs/$nixpkgsVersion"
 )
 
+if [[ "$resumable" == "1" ]]; then
+  curl+=(--continue-at -)
+fi
+
 if ! [ -f "$SSL_CERT_FILE" ]; then
     curl+=(--insecure)
 fi
@@ -63,7 +66,7 @@ tryDownload() {
     # if we get error code 18, resume partial download
     while [ "$curlexit" -eq 18 ]; do
        # keep this inside an if statement, since on failure it doesn't abort the script
-       if "${curl[@]}" -C - --fail "$url" --output "$target" 2> >(tr '\r' '\n'); then
+       if "${curl[@]}" --fail "$url" --output "$target" 2> >(tr '\r' '\n'); then
           success=1
           break
        else
diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
index 0fff1c5861e0..54e836dff176 100644
--- a/pkgs/build-support/fetchurl/default.nix
+++ b/pkgs/build-support/fetchurl/default.nix
@@ -196,6 +196,9 @@ lib.extendMkDerivation {
       # If true, set executable bit on downloaded file
       executable ? false,
 
+      # Make download resumable
+      resumable ? true,
+
       # If set, don't download the file, but write a list of all possible
       # URLs (resulting from resolving mirror:// URLs) to $out.
       showURLs ? false,
@@ -375,6 +378,7 @@ lib.extendMkDerivation {
       inherit
         curlOptsList
         downloadToTemp
+        resumable
         executable
         mirrorsListFile
         postFetch
