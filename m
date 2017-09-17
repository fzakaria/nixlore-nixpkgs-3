From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] travis-ci: rework travis-nox-review-pr.sh tasks
Date: Sun, 17 Sep 2017 19:47:32 +0000
Message-ID: <29506.patch.76ea6c564328@nixpkgs.nixlore.dev>
In-Reply-To: <29506@nixpkgs.nixlore.dev>
References: <29506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29506/commits/76ea6c5643282718efd518565b98546fb25994a4
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’ve cleaned up some of the commands and added the ‘-Q’ option. I hadn’t seen
this option before, but it seems to quiet nix-build’s fetching. Maybe it will
make our logs a little shorter.
---
 maintainers/scripts/travis-nox-review-pr.sh | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/maintainers/scripts/travis-nox-review-pr.sh b/maintainers/scripts/travis-nox-review-pr.sh
index 2ada7cfabe2b..283f68a401e8 100755
--- a/maintainers/scripts/travis-nox-review-pr.sh
+++ b/maintainers/scripts/travis-nox-review-pr.sh
@@ -11,49 +11,51 @@ while test -n "$1"; do
         nixpkgs-verify)
             echo "=== Verifying that nixpkgs evaluates..."
 
-            nix-env --file $TRAVIS_BUILD_DIR --query --available --json > /dev/null
+            nix-env -f. -qa --json > /dev/null
             ;;
 
         nixos-options)
             echo "=== Checking NixOS options"
 
-            nix-build $TRAVIS_BUILD_DIR/nixos/release.nix --attr options --show-trace
+            nix-build nixos/release.nix -A options --show-trace -Q
             ;;
 
         nixos-manual)
             echo "=== Checking NixOS manuals"
 
-            nix-build $TRAVIS_BUILD_DIR/nixos/release.nix --attr manual --show-trace
+            nix-build nixos/release.nix -A manual --show-trace -Q
             ;;
 
         nixpkgs-manual)
             echo "=== Checking nixpkgs manuals"
 
-            nix-build $TRAVIS_BUILD_DIR/pkgs/top-level/release.nix --attr manual --show-trace
+            nix-build pkgs/top-level/release.nix -A manual --show-trace -Q
             ;;
 
         nixpkgs-tarball)
             echo "=== Checking nixpkgs tarball creation"
 
-            nix-build $TRAVIS_BUILD_DIR/pkgs/top-level/release.nix --attr tarball --show-trace
+            nix-build pkgs/top-level/release.nix -A tarball --show-trace -Q
             ;;
 
         nixpkgs-unstable)
             echo "=== Checking nixpkgs unstable job"
 
-            nix-instantiate $TRAVIS_BUILD_DIR/pkgs/top-level/release.nix --attr unstable --show-trace
+            nix-instantiate pkgs/top-level/release.nix -A unstable \
+                                                       --show-trace -Q
             ;;
 
         nixpkgs-lint)
             echo "=== Checking nixpkgs lint"
 
-            nix-shell --packages nixpkgs-lint --run "nixpkgs-lint -f $TRAVIS_BUILD_DIR"
+            nix-shell -p nixpkgs-lint \
+                      --run "nixpkgs-lint -f $TRAVIS_BUILD_DIR"
             ;;
 
         nox)
             # build nox (+ a basic nix-shell env) silently so it's not in the
             # log
-            nix-build '<nixpkgs>' -A nox > /dev/null
+            nix-build '<nixpkgs>' -A nox -Q > /dev/null
 
             args=""
             if [ "$TRAVIS_PULL_REQUEST" == "false" ]; then
