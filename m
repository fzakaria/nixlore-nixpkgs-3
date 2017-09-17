From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/7]_travis-ci:_don=E2=80=99t_merge_prs?=
Date: Sun, 17 Sep 2017 19:47:27 +0000
Message-ID: <29506.patch.275f9f9ceaf2@nixpkgs.nixlore.dev>
In-Reply-To: <29506@nixpkgs.nixlore.dev>
References: <29506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29506/commits/275f9f9ceaf2392a91b992cb8f0bcaa0e3e0a672
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Travis has a frustrating habit of wanting to merge PRs into master. This is
fine when Nixpkgs is working 100% but that means that when master is failing
the PR is also failing (even though the PR author has literally no control over
master). This is a solution that I think will work out better for everybody.

First, ‘nox-review pr’ has a new option called --no-merge that will mean that
nox-review won’t try to merge PRs into master. Note that Nox was updated in
94400c0. To prevent Travis from breaking, please verify that this is in
nixpkgs-unstable. You can verify with,

$ if git merge-base --is-ancestor 94400c0 $(git ls-remote \
    https://github.com/nixos/nixpkgs-channels refs/heads/nixpkgs-unstable \
    | awk '{print $1}'); then echo ok to merge; else echo do not merge; fi

Second, the Travis CI script will now check out the HEAD commit of the PR (which
the author can actually change) instead of the MERGE commit.

Together, these changes should mean that PR authors are only responsible for
their own HEADs. This may solve some potential problems but also means PR
authors should start carrying about what is actually in HEAD. Basically, you
should branching off of a working version of Nixpkgs. This should probably be a
commit of something that has gone through Hydra testing like nixpkgs-17.09-darwin or
nixos-17.09. At the very least you should branch off of nixpkgs-unstable unless
you absolutely need something that has been touched since then! (in that case
just branch off of the latest working commit). Basic idea, do NOT blindly branch
off of nixpkgs/master!

This is a preliminary note I’ve made that should probably be included somewhere.
I’ll probably make a mailing list request. Note to PR authors:

‘For Travis CI to succeed, you need to pay attention to what Nixpkgs commit you
branched off of. Because Nixpkgs is huge, Travis CI needs the binary cache to be
available, so you need to make sure your base commit has entered the binary
cache. It is recommended that you use nixpkgs-unstable or nixos-unstable as a
base. The following commands will set this up for you,

$ git remote add https://github.com/nixos/nixpkgs-channels nixpkgs-channels
$ git fetch nixpkgs-channels nixpkgs-unstable

and to create a new branch,
$ git checkout -b YOUR_BRANCH_NAME nixpkgs-channels/nixpkgs-unstable

or if you have already create a branch,
$ git rebase nixpkgs-channels/nixpkgs-unstable

Make sure you still merge into nixpkgs master! If there are merge conflicts with
master, you probably will not be able to use Travis CI until one of the channels
has included the most recent changes. Unfortunately, this means that big
changes to Nixpkgs will almost always fail Travis CI.’
---
 .travis.yml                                 | 18 ++++++++++--------
 maintainers/scripts/travis-nox-review-pr.sh |  3 ++-
 2 files changed, 12 insertions(+), 9 deletions(-)

diff --git a/.travis.yml b/.travis.yml
index e746d390e760..c6978b4288f1 100644
--- a/.travis.yml
+++ b/.travis.yml
@@ -5,28 +5,30 @@ sudo: true
 # ..as per:  https://docs.travis-ci.com/user/ci-environment/#Virtualization-environments
 # Nixpkgs PR tests OOM with 4G: https://github.com/NixOS/nixpkgs/issues/24200
 
+script:
+  - if [ "$TRAVIS_PULL_REQUEST" != false ]; then
+      git fetch origin +refs/pull/$TRAVIS_PULL_REQUEST/head;
+      git checkout -qf FETCH_HEAD;
+    fi
+  - ./maintainers/scripts/travis-nox-review-pr.sh $TARGETS
+
 matrix:
     include:
         - os: linux
           sudo: required
-          script:
-              - ./maintainers/scripts/travis-nox-review-pr.sh nixpkgs-verify nixpkgs-manual nixpkgs-tarball nixpkgs-unstable
-              - ./maintainers/scripts/travis-nox-review-pr.sh nixos-options nixos-manual
           env:
-            - BUILD_TYPE="Test Nixpkgs evaluation & NixOS manual build"
+            - TARGETS='nixpkgs-verify nixpkgs-manual nixpkgs-tarball nixpkgs-unstable nixos-options'
         - os: linux
           sudo: required
           dist: trusty
           before_script:
               - sudo mount -o remount,exec,size=2G,mode=755 /run/user
-          script: ./maintainers/scripts/travis-nox-review-pr.sh nox pr
           env:
-            - BUILD_TYPE="Build affected packages (Linux)"
+            - TARGETS='nox pr'
         - os: osx
           osx_image: xcode7.3
-          script: ./maintainers/scripts/travis-nox-review-pr.sh nox pr
           env:
-            - BUILD_TYPE="Build affected packages (macOS)"
+            - TARGETS='nox pr'
 env:
     global:
         - GITHUB_TOKEN=5edaaf1017f691ed34e7f80878f8f5fbd071603f
diff --git a/maintainers/scripts/travis-nox-review-pr.sh b/maintainers/scripts/travis-nox-review-pr.sh
index 4da4f7dacfae..3b9764d7d31d 100755
--- a/maintainers/scripts/travis-nox-review-pr.sh
+++ b/maintainers/scripts/travis-nox-review-pr.sh
@@ -68,7 +68,8 @@ while test -n "$1"; do
                     token="--token $GITHUB_TOKEN"
                 fi
 
-                nix-shell --packages nox --run "nox-review pr --slug $TRAVIS_REPO_SLUG $token $TRAVIS_PULL_REQUEST"
+                nix-shell --packages nox \
+                          --run "nox-review pr --no-merge --slug $TRAVIS_REPO_SLUG $token $TRAVIS_PULL_REQUEST"
             fi
             ;;
 
