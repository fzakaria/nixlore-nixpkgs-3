From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] travis-ci: really build nox silently
Date: Sun, 17 Sep 2017 19:47:31 +0000
Message-ID: <29506.patch.a2ced2149e5e@nixpkgs.nixlore.dev>
In-Reply-To: <29506@nixpkgs.nixlore.dev>
References: <29506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29506/commits/a2ced2149e5ef483153956f7c633e078e36ce159
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-shell --command true doesn’t seem to work as expected. Instead just redirect
to /dev/null.
---
 maintainers/scripts/travis-nox-review-pr.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/maintainers/scripts/travis-nox-review-pr.sh b/maintainers/scripts/travis-nox-review-pr.sh
index 0840ffa2b37e..2ada7cfabe2b 100755
--- a/maintainers/scripts/travis-nox-review-pr.sh
+++ b/maintainers/scripts/travis-nox-review-pr.sh
@@ -53,7 +53,7 @@ while test -n "$1"; do
         nox)
             # build nox (+ a basic nix-shell env) silently so it's not in the
             # log
-            nix-shell -p nox stdenv --command true
+            nix-build '<nixpkgs>' -A nox > /dev/null
 
             args=""
             if [ "$TRAVIS_PULL_REQUEST" == "false" ]; then
