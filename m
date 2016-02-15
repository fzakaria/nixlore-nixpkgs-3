From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] travis-ci: use travis_wait function
Date: Mon, 15 Feb 2016 12:32:29 +0000
Message-ID: <13006.patch.8e6446596f10@nixpkgs.nixlore.dev>
In-Reply-To: <13006@nixpkgs.nixlore.dev>
References: <13006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13006/commits/8e6446596f101d54618c9b3a785cd962680c2995
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream: https://github.com/travis-ci/travis-build/pull/206
---
 .travis.yml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.travis.yml b/.travis.yml
index 402347d5eda6..6fbbe3f00fd6 100644
--- a/.travis.yml
+++ b/.travis.yml
@@ -4,4 +4,4 @@ sudo: required
 dist: trusty
 before_install: ./maintainers/scripts/travis-nox-review-pr.sh nix
 install: ./maintainers/scripts/travis-nox-review-pr.sh nox
-script: ./maintainers/scripts/travis-nox-review-pr.sh build
+script: travis_wait 119 ./maintainers/scripts/travis-nox-review-pr.sh build
