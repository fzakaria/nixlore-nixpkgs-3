From: "pe@pijul.org" <pe@pijul.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] Shorter symlink_dependencies
Date: Mon, 19 Feb 2018 11:01:53 +0000
Message-ID: <35171.patch.f278863557f1@nixpkgs.nixlore.dev>
In-Reply-To: <35171@nixpkgs.nixlore.dev>
References: <35171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35171/commits/f278863557f169cf5265d06b6b19414ab79ed86c
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/build-rust-crate.nix | 21 ++++++--------------
 1 file changed, 6 insertions(+), 15 deletions(-)

diff --git a/pkgs/build-support/rust/build-rust-crate.nix b/pkgs/build-support/rust/build-rust-crate.nix
index ce7e079bef81..85fdc85e01a2 100644
--- a/pkgs/build-support/rust/build-rust-crate.nix
+++ b/pkgs/build-support/rust/build-rust-crate.nix
@@ -62,16 +62,11 @@ let makeDeps = dependencies:
       ${echo_build_heading colors}
       ${noisily colors verbose}
       symlink_dependency() {
-      # $1 is the nix-store path of a dependency
+        # $1 is the nix-store path of a dependency
+        # $2 is the target path
         i=$1
-	dest=target/deps
-	if [ ! -z "$2" ]; then
-           if [[ "$2" == "--buildDep" ]]; then
-             dest=target/buildDeps
-           fi
-	fi
-        ln -s -f $i/lib/*.rlib $dest #*/
-        ln -s -f $i/lib/*.so $i/lib/*.dylib $dest #*/
+        ln -s -f $i/lib/*.rlib $2 #*/
+        ln -s -f $i/lib/*.so $i/lib/*.dylib $2 #*/
         if [ -e "$i/lib/link" ]; then
             cat $i/lib/link >> target/link
             cat $i/lib/link >> target/link.final
@@ -84,15 +79,11 @@ let makeDeps = dependencies:
       mkdir -p target/{deps,lib,build,buildDeps}
       chmod uga+w target -R
       for i in ${completeDepsDir}; do
-        symlink_dependency $i
+        symlink_dependency $i target/deps
       done
       for i in ${completeBuildDepsDir}; do
-         echo "BUILDDEPS"
-         symlink_dependency $i --buildDep
+         symlink_dependency $i target/buildDeps
       done
-      echo ">>>>>>>>>>>>>>"
-      find target/buildDeps
-      echo "<<<<<<<<<<<<<<"
       if [[ -e target/link ]]; then
         sort -u target/link > target/link.sorted
         mv target/link.sorted target/link
