From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] try using nox from nixpkgs
Date: Tue, 31 May 2016 11:35:29 +0000
Message-ID: <15857.patch.3de9aa4747ab@nixpkgs.nixlore.dev>
In-Reply-To: <15857@nixpkgs.nixlore.dev>
References: <15857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15857/commits/3de9aa4747ab62ef65899efae14e7e30f3d698ed
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .travis.yml                                 | 8 ++------
 maintainers/scripts/travis-nox-review-pr.sh | 6 +++---
 2 files changed, 5 insertions(+), 9 deletions(-)

diff --git a/.travis.yml b/.travis.yml
index bfd7ca34f622..1b607991f033 100644
--- a/.travis.yml
+++ b/.travis.yml
@@ -1,16 +1,12 @@
 matrix:
     include:
         - os: linux
-          language: python
-          python: "3.4"
+          language: generic
           sudo: required
           dist: trusty
-          before_install: ./maintainers/scripts/travis-nox-review-pr.sh nix
         - os: osx
           language: generic
           osx_image: xcode7.3
-          before_install:
-              - brew upgrade && brew install python
-              - ./maintainers/scripts/travis-nox-review-pr.sh nix
+before_install: ./maintainers/scripts/travis-nox-review-pr.sh nix
 install: ./maintainers/scripts/travis-nox-review-pr.sh nox
 script: ./maintainers/scripts/travis-nox-review-pr.sh build
diff --git a/maintainers/scripts/travis-nox-review-pr.sh b/maintainers/scripts/travis-nox-review-pr.sh
index 02e9cbefb34e..ffe817bc8bea 100755
--- a/maintainers/scripts/travis-nox-review-pr.sh
+++ b/maintainers/scripts/travis-nox-review-pr.sh
@@ -17,9 +17,9 @@ if [[ $1 == nix ]]; then
     echo "=== Verifying that nixpkgs evaluates..."
     nix-env -f. -qa --json >/dev/null
 elif [[ $1 == nox ]]; then
+    source $HOME/.nix-profile/etc/profile.d/nix.sh
     echo "=== Installing nox..."
-    git clone -q https://github.com/madjar/nox
-    pip --quiet install -e nox
+    nix-build -A nox '<nixpkgs>'
 elif [[ $1 == build ]]; then
     source $HOME/.nix-profile/etc/profile.d/nix.sh
 
@@ -38,7 +38,7 @@ elif [[ $1 == build ]]; then
     else
         echo "=== Checking PR"
 
-        if ! nox-review pr ${TRAVIS_PULL_REQUEST}; then
+        if ! nix-shell -p nox --run "nox-review pr ${TRAVIS_PULL_REQUEST}"; then
             if sudo dmesg | egrep 'Out of memory|Killed process' > /tmp/oom-log; then
                 echo "=== The build failed due to running out of memory:"
                 cat /tmp/oom-log
