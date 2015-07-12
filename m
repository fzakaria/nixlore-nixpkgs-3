From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Remove dependency on sudo in travis build
Date: Sun, 12 Jul 2015 10:56:25 +0000
Message-ID: <8770.patch.cfc06d589bb2@nixpkgs.nixlore.dev>
In-Reply-To: <8770@nixpkgs.nixlore.dev>
References: <8770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8770/commits/cfc06d589bb2df09391954605b6371c23ccf60ea
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This way we can use the new container-based travis architecture
with improved performance.

See http://docs.travis-ci.com/user/migrating-from-legacy/.
---
 .travis.yml                                 | 2 +-
 maintainers/scripts/travis-nox-review-pr.sh | 7 ++++---
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/.travis.yml b/.travis.yml
index dbb04e29ee03..8dde4d827bef 100644
--- a/.travis.yml
+++ b/.travis.yml
@@ -1,6 +1,6 @@
 language: python
 python: "3.4"
-sudo: required
+sudo: false
 before_install: ./maintainers/scripts/travis-nox-review-pr.sh nix
 install: ./maintainers/scripts/travis-nox-review-pr.sh nox
 script: ./maintainers/scripts/travis-nox-review-pr.sh build
diff --git a/maintainers/scripts/travis-nox-review-pr.sh b/maintainers/scripts/travis-nox-review-pr.sh
index 545499557479..eb9691c11054 100755
--- a/maintainers/scripts/travis-nox-review-pr.sh
+++ b/maintainers/scripts/travis-nox-review-pr.sh
@@ -2,6 +2,7 @@
 set -e
 
 export NIX_CURL_FLAGS=-sS
+export NIX_CONF_DIR=/tmp/etc/nix
 
 if [[ $1 == nix ]]; then
     echo "=== Installing Nix..."
@@ -10,8 +11,8 @@ if [[ $1 == nix ]]; then
     source $HOME/.nix-profile/etc/profile.d/nix.sh
 
     # Make sure we can use hydra's binary cache
-    sudo mkdir /etc/nix
-    sudo tee /etc/nix/nix.conf <<EOF >/dev/null
+    sudo mkdir $NIX_CONF_DIR
+    sudo tee $NIX_CONF_DIR/nix.conf <<EOF >/dev/null
 binary-caches = http://cache.nixos.org http://hydra.nixos.org
 trusted-binary-caches = http://hydra.nixos.org
 build-max-jobs = 4
@@ -33,7 +34,7 @@ elif [[ $1 == build ]]; then
         echo "=== Checking PR"
 
         if ! nox-review pr ${TRAVIS_PULL_REQUEST}; then
-            if sudo dmesg | egrep 'Out of memory|Killed process' > /tmp/oom-log; then
+            if dmesg | egrep 'Out of memory|Killed process' > /tmp/oom-log; then
                 echo "=== The build failed due to running out of memory:"
                 cat /tmp/oom-log
                 echo "=== Please disregard the result of this Travis build."
