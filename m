From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rust build support: Find Cargo.lock file upwards in tree
Date: Sat, 14 Oct 2017 15:45:05 +0000
Message-ID: <30412.patch.06279b45db4c@nixpkgs.nixlore.dev>
In-Reply-To: <30412@nixpkgs.nixlore.dev>
References: <30412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30412/commits/06279b45db4c96b68a63597fa9991c4b453f7d86
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cargo, the build tool for the rust ecosystem, provides a feature named
"workspaces". In workspaces, multiple library- and binary-crates can be
bundled together in one repository/project.

The workspace functionality also provides functionality where
dependencies are built once for several crates in the workspace. Thus
the "Cargo.lock" file (as well as the ./target folder where the final
binary lives) are placed in the top-level directory of the repository,
while the `cargo build` command may be called somewhere in the working
tree.

Because of this we need to make sure that we find the `Cargo.lock` file
by not only searching the current directory but also the directories
above the `${sourceRoot}`.

This change introduces a little helper to walk up the file tree and
check for a file, starting with the current directory.
---
 pkgs/build-support/rust/fetch-cargo-deps | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/rust/fetch-cargo-deps b/pkgs/build-support/rust/fetch-cargo-deps
index 3c7e034364f4..be7c6e35ceca 100755
--- a/pkgs/build-support/rust/fetch-cargo-deps
+++ b/pkgs/build-support/rust/fetch-cargo-deps
@@ -50,7 +50,18 @@ EOF
     export CARGO_HOME=$out
     cd $src
 
-    if [[ ! -f Cargo.lock ]]; then
+    find_upwards() {
+        [[ "$(realpath "$1")" == "/" ]] && return 1
+        if [ -f "$1/$2" ]; then
+            echo "$1/$2"
+        else
+            find_upwards "../$1" "$2"
+        fi
+    }
+
+    cargo_lock=$(find_upwards . "Cargo.lock")
+
+    if [[ -z "$cargo_lock" ]]; then
         echo
         echo "ERROR: The Cargo.lock file doesn't exist"
         echo
