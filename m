From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] travis-ci: redo nox-review logic
Date: Sun, 17 Sep 2017 19:47:28 +0000
Message-ID: <29506.patch.010bb652f221@nixpkgs.nixlore.dev>
In-Reply-To: <29506@nixpkgs.nixlore.dev>
References: <29506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29506/commits/010bb652f22107ece730de336af0fdda2923eb81
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will now rebuild branches one commit at a time using nox-review.
---
 .travis.yml                                 |  4 ++--
 maintainers/scripts/travis-nox-review-pr.sh | 21 ++++++++++-----------
 2 files changed, 12 insertions(+), 13 deletions(-)

diff --git a/.travis.yml b/.travis.yml
index c6978b4288f1..9e47c7117cac 100644
--- a/.travis.yml
+++ b/.travis.yml
@@ -24,11 +24,11 @@ matrix:
           before_script:
               - sudo mount -o remount,exec,size=2G,mode=755 /run/user
           env:
-            - TARGETS='nox pr'
+            - TARGETS=nox
         - os: osx
           osx_image: xcode7.3
           env:
-            - TARGETS='nox pr'
+            - TARGETS=nox
 env:
     global:
         - GITHUB_TOKEN=5edaaf1017f691ed34e7f80878f8f5fbd071603f
diff --git a/maintainers/scripts/travis-nox-review-pr.sh b/maintainers/scripts/travis-nox-review-pr.sh
index 3b9764d7d31d..0840ffa2b37e 100755
--- a/maintainers/scripts/travis-nox-review-pr.sh
+++ b/maintainers/scripts/travis-nox-review-pr.sh
@@ -51,26 +51,25 @@ while test -n "$1"; do
             ;;
 
         nox)
-            echo "=== Fetching Nox from binary cache"
-
-            # build nox (+ a basic nix-shell env) silently so it's not in the log
+            # build nox (+ a basic nix-shell env) silently so it's not in the
+            # log
             nix-shell -p nox stdenv --command true
-            ;;
 
-        pr)
+            args=""
             if [ "$TRAVIS_PULL_REQUEST" == "false" ]; then
-                echo "=== No pull request found"
+                echo "=== Build $TRAVIS_BRANCH branch"
+                args="wip --against $TRAVIS_BRANCH^"
             else
                 echo "=== Building pull request #$TRAVIS_PULL_REQUEST"
 
-                token=""
+                args="pr --no-merge --slug $TRAVIS_REPO_SLUG"
                 if [ -n "$GITHUB_TOKEN" ]; then
-                    token="--token $GITHUB_TOKEN"
+                    args="$args --token $GITHUB_TOKEN"
                 fi
-
-                nix-shell --packages nox \
-                          --run "nox-review pr --no-merge --slug $TRAVIS_REPO_SLUG $token $TRAVIS_PULL_REQUEST"
+                args="$args $TRAVIS_PULL_REQUEST"
             fi
+
+            nix-shell -p nox --run "nox-review $args"
             ;;
 
         *)
