From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] travis-ci: fix nox silencer
Date: Sun, 17 Sep 2017 19:47:33 +0000
Message-ID: <29506.patch.619b0a321512@nixpkgs.nixlore.dev>
In-Reply-To: <29506@nixpkgs.nixlore.dev>
References: <29506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29506/commits/619b0a321512e118d92cccd0242f7f6af8b55d55
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-build outputs most stuff to stderr, so just redirect that back to stdout.
---
 maintainers/scripts/travis-nox-review-pr.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/maintainers/scripts/travis-nox-review-pr.sh b/maintainers/scripts/travis-nox-review-pr.sh
index 283f68a401e8..c65ca3d2e648 100755
--- a/maintainers/scripts/travis-nox-review-pr.sh
+++ b/maintainers/scripts/travis-nox-review-pr.sh
@@ -55,7 +55,7 @@ while test -n "$1"; do
         nox)
             # build nox (+ a basic nix-shell env) silently so it's not in the
             # log
-            nix-build '<nixpkgs>' -A nox -Q > /dev/null
+            nix-build '<nixpkgs>' -A nox -Q > /dev/null 2>&1
 
             args=""
             if [ "$TRAVIS_PULL_REQUEST" == "false" ]; then
