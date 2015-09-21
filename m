From: "Alexander V. Nikolaev" <avn@daemon.hole.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-prefetch-scripts: Add prefetcher for github
Date: Mon, 21 Sep 2015 09:30:56 +0000
Message-ID: <9978.patch.56f635d73bbc@nixpkgs.nixlore.dev>
In-Reply-To: <9978@nixpkgs.nixlore.dev>
References: <9978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9978/commits/56f635d73bbc4f6e03b555306d247fe1534621e8
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Implements prefetchers for major source hostings, corresponding to
`fetchFromGitHub`, `fetchFromBitbucket` and others.
---
 pkgs/build-support/fetchzip/nix-prefetch-zip  | 10 +-
 .../nix-prefetch-scripts/default.nix          |  4 +
 .../nix-prefetch-scripts/nix-prefetch-github  | 97 +++++++++++++++++++
 3 files changed, 110 insertions(+), 1 deletion(-)
 create mode 100755 pkgs/tools/package-management/nix-prefetch-scripts/nix-prefetch-github

diff --git a/pkgs/build-support/fetchzip/nix-prefetch-zip b/pkgs/build-support/fetchzip/nix-prefetch-zip
index ccc03e087e52..48652cacdcff 100755
--- a/pkgs/build-support/fetchzip/nix-prefetch-zip
+++ b/pkgs/build-support/fetchzip/nix-prefetch-zip
@@ -73,7 +73,15 @@ mkdir -p $unpackDirTmp
 unpackDir=$tmp/unpacked/$name
 mkdir -p $unpackDir
 
-downloadedFile=$tmp/$name
+case "$name" in
+    *.tar | *.tar.* | *.tgz | *.tbz2 | *.zip | *.tar.xz | *.tar.lzma)
+      downloadedFile=$tmp/$name
+      ;;
+    *)
+      # Cover cases, when $name is just like "nixpkgs-${rev}-src", but archive url contain proper suffix (as in github archive urls)
+      downloadedFile=$tmp/$(basename "$url")
+      ;;
+esac
 
 unpackFile() {
   local curSrc="$1"
diff --git a/pkgs/tools/package-management/nix-prefetch-scripts/default.nix b/pkgs/tools/package-management/nix-prefetch-scripts/default.nix
index 07cbd99a10ba..11ea6187c863 100644
--- a/pkgs/tools/package-management/nix-prefetch-scripts/default.nix
+++ b/pkgs/tools/package-management/nix-prefetch-scripts/default.nix
@@ -27,6 +27,10 @@ stdenv.mkDerivation {
     copyScript "bzr" ${../../../build-support/fetchbzr/nix-prefetch-bzr} ${bazaar}
     copyScript "cvs" ${../../../build-support/fetchcvs/nix-prefetch-cvs} ${cvs}
     copyScript "zip" ${../../../build-support/fetchzip/nix-prefetch-zip} ${unzip} ${curl}
+
+    for each in github bitbucket savannah repoorcz gitlab gitorious; do
+      copyScript $each ${./nix-prefetch-github} ${unzip} ${curl} $out
+    done
   '';
 
   meta = with stdenv.lib; {
diff --git a/pkgs/tools/package-management/nix-prefetch-scripts/nix-prefetch-github b/pkgs/tools/package-management/nix-prefetch-scripts/nix-prefetch-github
new file mode 100755
index 000000000000..6a331d59f3b9
--- /dev/null
+++ b/pkgs/tools/package-management/nix-prefetch-scripts/nix-prefetch-github
@@ -0,0 +1,97 @@
+#! /bin/sh -e
+
+usage(){
+    echo  >&2 "syntax: nix-prefetch-$site [OPTIONS] [OWNER REPO REV [EXPECTED-HASH]]
+
+Options:
+      --owner       owner       The owner of the repo to fetch.
+      --ewpo        repo        The repo to fetch from.
+      --revision    revision    The revision to fetch.
+      --site        site        The site to take repo snapshot from: github, gitlab, repoorcz, savannah (only git), gitorious, bitbucket (defaults to $site)
+      --name        name        The name to use for the store path (defaults to \`basename \$url\`).
+      --hash        hash        The hash of unpacked archive.
+      --hash-type   type        Use the specified cryptographic hash algorithm, which can be one of md5, sha1, and sha256.
+      --leave-root              Keep the root directory of the archive.
+      --help                    Show this help text.
+"
+    exit 1
+}
+
+site="$(basename $0 | sed 's,\-wrapped,,; s,\.*nix\-prefetch\-,,')"
+leaveRoot=""
+name=""
+argi=0
+argfun=""
+for arg; do
+  if test -z "$argfun"; then
+    case $arg in
+      --owner) argfun=set_owner;;
+      --repo) argfun=set_repo;;
+      --revision) argfun=set_rev;;
+      --site) argfun=set_site;;
+      --name) argfun=set_name;;
+      --hash) argfun=set_expHash;;
+      --hash-type) argfun=set_hashType;;
+      --leave-root) leaveRoot="--leave-root";;
+      --help) usage;;
+      --*) usage;;
+      *) argi=$(($argi + 1))
+         case $argi in
+           1) owner=$arg;;
+           2) repo=$arg;;
+           3) rev=$arg;;
+           4) expHash=$arg;;
+           *) echo "Unexpected argument: $arg" >&2
+              usage
+              ;;
+         esac
+         ;;
+    esac
+  else
+    case $argfun in
+      set_*)
+        var=$(echo $argfun | sed 's,^set_,,')
+        eval "$var=\$arg"
+        ;;
+    esac
+    argfun=""
+  fi
+done
+
+case "$site" in
+  "github") url="https://github.com/${owner}/${repo}/archive/${rev}.tar.gz" ;;
+  "bitbucket") url="https://bitbucket.org/${owner}/${repo}/get/${rev}.tar.gz" ;;
+  "gitorious") url="https://gitorious.org/${owner}/${repo}/archive/${rev}.tar.gz";;
+  "savannah") url="http://git.savannah.gnu.org/cgit/${repo}.git/snapshot/${repo}-${rev}.tar.gz";;
+  "repoorcz") url="http://git.savannah.gnu.org/cgit/${repo}.git/snapshot/${repo}-${rev}.tar.gz";;
+  "gitlab") url="https://gitlab.com/${owner}/${repo}/repository/archive.tar.gz?ref=${rev}";;
+  *)
+    echo "Error: unknown --site $site given" >&2
+    usage
+    ;;
+esac
+
+missing() {
+    echo "--$1 not specified" >&2
+    usage
+}
+
+if test -z "$repo"; then
+    missing repo
+fi
+if test -z "$owner"; then
+    missing owner
+fi
+if test -z "$rev"; then
+    missing revision
+fi
+
+if test -z "$name"; then
+  name="$repo-$rev-src"
+fi
+
+if test -z "$hashType"; then
+  hashType=sha256
+fi
+
+exec nix-prefetch-zip --url "$url" --name "$name" --hash "$expHash" --hash-type "$hashType" $leaveRoot
