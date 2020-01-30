From: "Happy River" <happyriver93@runbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/29] mastodon: add ability to build forks without semantic versions
Date: Thu, 30 Jan 2020 05:17:44 +0000
Message-ID: <78810.patch.86342dfec43c@nixpkgs.nixlore.dev>
In-Reply-To: <78810@nixpkgs.nixlore.dev>
References: <78810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78810/commits/86342dfec43ca764e4b17f6fbe0638107669fce9
X-GitHub-Login: happy-river
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Support Mastodon forks such as glitch-soc which do not
use version numbers (which are required by yarn2nix) by
allowing the maintainer to supply one to update.sh.
---
 pkgs/servers/mastodon/update.sh | 24 +++++++++++++++++-------
 1 file changed, 17 insertions(+), 7 deletions(-)

diff --git a/pkgs/servers/mastodon/update.sh b/pkgs/servers/mastodon/update.sh
index b6801b22f0e5..b34d1b104138 100755
--- a/pkgs/servers/mastodon/update.sh
+++ b/pkgs/servers/mastodon/update.sh
@@ -18,6 +18,11 @@ while [[ $# -gt 0 ]]; do
         shift # past argument
         shift # past value
         ;;
+	--rev)
+	REVISION="$2"
+        shift # past argument
+        shift # past value
+        ;;
         *)    # unknown option
         POSITIONAL+=("$1")
         shift # past argument
@@ -26,13 +31,18 @@ while [[ $# -gt 0 ]]; do
 done
 
 if [[ -z "$VERSION" || -n "$POSITIONAL" ]]; then
-    echo "Usage: update.sh [--url URL] --ver VERSION"
-    echo "URL may be any path acceptable to 'git clone' and VERSION any revision"
-    echo "acceptable to 'git checkout'.  If URL is not provided, it defaults"
-    echo "to https://github.com/tootsuite/mastodon.git."
+    echo "Usage: update.sh [--url URL] --ver VERSION [--rev REVISION]"
+    echo "URL may be any path acceptable to 'git clone' and VERSION the"
+    echo "semantic version number.  If VERSION is not a revision acceptable to"
+    echo "'git checkout', you must provide one in REVISION.  If URL is not"
+    echo "provided, it defaults to https://github.com/tootsuite/mastodon.git."
     exit 1
 fi
 
+if [[ -z "$REVISION" ]]; then
+    REVISION="$VERSION"
+fi
+
 rm -f gemset.nix yarn.nix version.nix version.patch source.nix package.json
 TARGET_DIR="$PWD"
 
@@ -53,8 +63,8 @@ function cleanup {
 }
 trap cleanup EXIT
 
-echo "Fetching source code from $URL"
-JSON=$(nix-prefetch-git --url "$URL" --rev "$VERSION"  2> $WORK_DIR/nix-prefetch-git.out)
+echo "Fetching source code $REVISION from $URL"
+JSON=$(nix-prefetch-git --url "$URL" --rev "$REVISION"  2> $WORK_DIR/nix-prefetch-git.out)
 SHA=$(echo $JSON | jq -r .sha256)
 FETCHED_SOURCE_DIR=$(grep '^path is' $WORK_DIR/nix-prefetch-git.out | sed 's/^path is //')
 
@@ -82,7 +92,7 @@ cat > source.nix << EOF
 { fetchgit, applyPatches }: let
   src = fetchgit {
     url = "$URL";
-    rev = "$VERSION";
+    rev = "$REVISION";
     sha256 = "$SHA";
   };
 in applyPatches {
