From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] travis-ci: allow fast finish with Nox
Date: Sun, 17 Sep 2017 19:47:30 +0000
Message-ID: <29506.patch.3bdf6bd2497a@nixpkgs.nixlore.dev>
In-Reply-To: <29506@nixpkgs.nixlore.dev>
References: <29506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29506/commits/3bdf6bd2497a4eae0b322ac456a1d75aaa614c26
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nox is unpredictable enough that I think it makes sense to not make it affect
the build status.
---
 .travis.yml | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/.travis.yml b/.travis.yml
index c0b325174036..c58cb44214f9 100644
--- a/.travis.yml
+++ b/.travis.yml
@@ -13,22 +13,22 @@ script:
   - ./maintainers/scripts/travis-nox-review-pr.sh $TARGETS
 
 matrix:
+    fast_finish: true
+    allow_failures:
+        - env: TARGETS=nox
     include:
         - os: linux
           sudo: required
-          env:
-            - TARGETS='nixpkgs-verify nixpkgs-manual nixpkgs-tarball nixpkgs-unstable nixos-options'
+          env: TARGETS='nixpkgs-verify nixpkgs-manual nixpkgs-tarball nixpkgs-unstable nixos-options'
         - os: linux
           sudo: required
           dist: trusty
           before_script:
               - sudo mount -o remount,exec,size=2G,mode=755 /run/user
-          env:
-            - TARGETS=nox
+          env: TARGETS=nox
         - os: osx
           osx_image: xcode7.3
-          env:
-            - TARGETS=nox
+          env: TARGETS=nox
 
 git:
     depth: 2
