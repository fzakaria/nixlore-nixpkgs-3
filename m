From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] travis: nitpick/yaml set width to 2 spaces
Date: Tue, 28 Jun 2016 16:59:13 +0000
Message-ID: <16580.patch.1219d2455e76@nixpkgs.nixlore.dev>
In-Reply-To: <16580@nixpkgs.nixlore.dev>
References: <16580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16580/commits/1219d2455e7614c10135a25996748026d3d33fd1
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was messing up my editor because YAML documents usually only have
two space indention.
---
 .travis.yml | 44 ++++++++++++++++++++++----------------------
 1 file changed, 22 insertions(+), 22 deletions(-)

diff --git a/.travis.yml b/.travis.yml
index c3e004e64a9e..bd2815d012f6 100644
--- a/.travis.yml
+++ b/.travis.yml
@@ -1,26 +1,26 @@
 matrix:
-    include:
-        - os: linux
-          language: generic
-          sudo: required
-          dist: trusty
-          script:
-              - ./maintainers/scripts/travis-nox-review-pr.sh verify
-              - ./maintainers/scripts/travis-nox-review-pr.sh check
-              - ./maintainers/scripts/travis-nox-review-pr.sh tarball
-        - os: linux
-          language: generic
-          sudo: required
-          dist: trusty
-          script: ./maintainers/scripts/travis-nox-review-pr.sh pr
-        - os: osx
-          language: generic
-          osx_image: xcode7.3
-          script: ./maintainers/scripts/travis-nox-review-pr.sh pr
+  include:
+    - os: linux
+      language: generic
+      sudo: required
+      dist: trusty
+      script:
+        - ./maintainers/scripts/travis-nox-review-pr.sh verify
+        - ./maintainers/scripts/travis-nox-review-pr.sh check
+        - ./maintainers/scripts/travis-nox-review-pr.sh tarball
+    - os: linux
+      language: generic
+      sudo: required
+      dist: trusty
+      script: ./maintainers/scripts/travis-nox-review-pr.sh pr
+    - os: osx
+      language: generic
+      osx_image: xcode7.3
+      script: ./maintainers/scripts/travis-nox-review-pr.sh pr
 install: ./maintainers/scripts/travis-nox-review-pr.sh install
 cache:
-    directories:
-        - $HOME/nix-1.11.2-x86_64-linux/
-        - $HOME/nix-1.11.2-x86_64-darwin/
+  directories:
+    - $HOME/nix-1.11.2-x86_64-linux/
+    - $HOME/nix-1.11.2-x86_64-darwin/
 git:
-    depth: 1
+  depth: 1
