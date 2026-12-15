From: "cr0n" <cr0n@cypherpunks.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] necesse-server: 1.3.3-24926468 -> 1.4.0-27036130
Date: Tue, 15 Dec 2026 23:31:07 +0000
Message-ID: <602995.patch.00df3d5cdd13@nixpkgs.nixlore.dev>
In-Reply-To: <602995@nixpkgs.nixlore.dev>
References: <602995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602995/commits/00df3d5cdd1326a833806bece73debbabb9b9d7a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a2b53f705cc2732dc0b90dfa86007fcd6242972d)
---
 pkgs/by-name/ne/necesse-server/package.nix |  6 +++---
 pkgs/by-name/ne/necesse-server/update.sh   | 23 +++-------------------
 2 files changed, 6 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/ne/necesse-server/package.nix b/pkgs/by-name/ne/necesse-server/package.nix
index 7c970dc428ec..fc036c3f0431 100644
--- a/pkgs/by-name/ne/necesse-server/package.nix
+++ b/pkgs/by-name/ne/necesse-server/package.nix
@@ -6,7 +6,7 @@
 }:
 
 let
-  version = "1.3.3-24926468";
+  version = "1.4.0-27036130";
   urlVersion = lib.replaceStrings [ "." ] [ "-" ] version;
 
 in
@@ -15,8 +15,8 @@ stdenvNoCC.mkDerivation {
   inherit version;
 
   src = fetchzip {
-    url = "https://necesse.pwn.sh/server/necesse-server-linux64-${urlVersion}.zip";
-    hash = "sha256-aql6KgkuA8lwCkt4DOgekvNyBMtP885SnOH8VK979vc=";
+    url = "https://necessegame.com/server/download/necesse-server-linux64-${urlVersion}.zip";
+    hash = "sha256-XQ1U2vy+ZN4EQcwgQ5Cg9cf0pjnzYPIwXyEhEESVMpk=";
   };
 
   # removing packaged jre since we use our own
diff --git a/pkgs/by-name/ne/necesse-server/update.sh b/pkgs/by-name/ne/necesse-server/update.sh
index d034702d1713..bb51b0c85714 100755
--- a/pkgs/by-name/ne/necesse-server/update.sh
+++ b/pkgs/by-name/ne/necesse-server/update.sh
@@ -3,30 +3,13 @@
 
 set -eu -o pipefail
 
-website=$(curl -sL https://necessegame.com/server)
-
 version=$(
-    echo "$website" \
+    curl -sL https://necessegame.com/server \
         | pup 'a[href*="linux64"] text{}' \
         | awk -F'[v ]' '/Linux64/ {print $4"-"$6}' \
         | sort -Vu \
         | tail -n1
 )
 
-if [[ $version =~ ^[0-9]+\.[0-9]+\.[0-9]+\-[0-9]+$ ]]; then
-    version_url=${version//./-}
-
-    # extract the expiring presigned S3 URL for the new zip
-    url=$(
-        echo "$website" \
-            | pup "a[href*=\"linux64-${version_url}\"] attr{href}" \
-            | sed 's/\&amp;/\&/g'
-    )
-
-    # call API to remote-fetch the zip immediately and keep it cached,
-    # then fetch the zip locally to get the SRI hash, then update.
-    # fails early if the zip cannot be remote-fetched / cached.
-    curl -s --fail-with-body "https://necesse.pwn.sh/cache.php?version=${version_url}" \
-        && sri=$(nix-prefetch-url --unpack "$url" | xargs nix hash convert --hash-algo sha256 --to sri) \
-        && update-source-version necesse-server "$version" "$sri"
-fi
+[[ $version =~ ^[0-9]+\.[0-9]+\.[0-9]+\-[0-9]+$ ]] \
+    && update-source-version necesse-server "$version"
