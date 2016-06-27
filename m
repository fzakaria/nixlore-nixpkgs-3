From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] travis: use community supported language
Date: Mon, 27 Jun 2016 21:34:31 +0000
Message-ID: <16563.patch.95b28da35365@nixpkgs.nixlore.dev>
In-Reply-To: <16563@nixpkgs.nixlore.dev>
References: <16563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16563/commits/95b28da35365c51ff1673baca9469b7f74a5bcf0
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switch to the "community supported" Nix version of Travis.
---
 .travis.yml                                 |  8 ++-----
 maintainers/scripts/travis-nox-review-pr.sh | 25 ---------------------
 2 files changed, 2 insertions(+), 31 deletions(-)

diff --git a/.travis.yml b/.travis.yml
index a70bf4a44080..3e2a506c3b5c 100644
--- a/.travis.yml
+++ b/.travis.yml
@@ -1,22 +1,18 @@
+language: nix
 matrix:
     include:
         - os: linux
-          language: generic
-          sudo: required
-          dist: trusty
+          sudo: false
           script:
               - ./maintainers/scripts/travis-nox-review-pr.sh verify
               - ./maintainers/scripts/travis-nox-review-pr.sh check
               - ./maintainers/scripts/travis-nox-review-pr.sh tarball
         - os: linux
-          language: generic
           sudo: required
           dist: trusty
           script: ./maintainers/scripts/travis-nox-review-pr.sh pr
         - os: osx
-          language: generic
           osx_image: xcode7.3
           script: ./maintainers/scripts/travis-nox-review-pr.sh pr
-install: ./maintainers/scripts/travis-nox-review-pr.sh install
 git:
     depth: 1
diff --git a/maintainers/scripts/travis-nox-review-pr.sh b/maintainers/scripts/travis-nox-review-pr.sh
index 025b27528e94..791a50b0ae80 100755
--- a/maintainers/scripts/travis-nox-review-pr.sh
+++ b/maintainers/scripts/travis-nox-review-pr.sh
@@ -1,14 +1,6 @@
 #! /usr/bin/env bash
 set -e
 
-# This should make Curl silent
-# but download-from-binary-cache doesn't respect
-export NIX_CURL_FLAGS=-sS
-
-if [ -d $HOME/.nix-profile ]; then
-    source $HOME/.nix-profile/etc/profile.d/nix.sh
-fi
-
 while test -n "$1"; do
 
     # tell Travis to use folding
@@ -16,23 +8,6 @@ while test -n "$1"; do
 
     case $1 in
 
-        install)
-            echo "=== Installing Nix..."
-
-            curl -sS https://nixos.org/nix/install | sh
-
-            # Make sure we can use hydra's binary cache
-            sudo mkdir /etc/nix
-            echo "build-max-jobs = 4" | sudo tee /etc/nix/nix.conf > /dev/null
-
-            # Make sure we can execute within /tmp in Linux
-            if [ "$TRAVIS_OS_NAME" == "linux" ]; then
-                sudo mount -o remount,exec /run
-                sudo mount -o remount,exec /run/user
-                sudo mount > /dev/null
-            fi
-            ;;
-
         verify)
             echo "=== Verifying that nixpkgs evaluates..."
 
