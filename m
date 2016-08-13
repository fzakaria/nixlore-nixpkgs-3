From: "Matthew Justin Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] travis: build stdenv also
Date: Sat, 13 Aug 2016 20:36:28 +0000
Message-ID: <17718.patch.7b2bd9fbfed1@nixpkgs.nixlore.dev>
In-Reply-To: <17718@nixpkgs.nixlore.dev>
References: <17718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17718/commits/7b2bd9fbfed10073df20a33b7e63ebcf12d3400b
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/travis-nox-review-pr.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/maintainers/scripts/travis-nox-review-pr.sh b/maintainers/scripts/travis-nox-review-pr.sh
index 8ff2258162fb..5fc932f10d0e 100755
--- a/maintainers/scripts/travis-nox-review-pr.sh
+++ b/maintainers/scripts/travis-nox-review-pr.sh
@@ -48,7 +48,7 @@ while test -n "$1"; do
             echo "=== Fetching Nox from binary cache"
 
             # build nox silently so it's not in the log
-            nix-build "<nixpkgs>" -A nox
+            nix-build "<nixpkgs>" -A nox -A stdenv
             ;;
 
         pr)
