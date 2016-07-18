From: "Matthew Justin Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] travis: mount /run/user as 755
Date: Mon, 18 Jul 2016 21:10:29 +0000
Message-ID: <17081.patch.dd72c722bf05@nixpkgs.nixlore.dev>
In-Reply-To: <17081@nixpkgs.nixlore.dev>
References: <17081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17081/commits/dd72c722bf058b627456498f2c382196bcca3cce
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .travis.yml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.travis.yml b/.travis.yml
index 3f2e3a47302c..77881dbc492c 100644
--- a/.travis.yml
+++ b/.travis.yml
@@ -10,7 +10,7 @@ matrix:
           sudo: required
           dist: trusty
           before_script:
-              - sudo mount -o remount,exec,size=2G /run/user
+              - sudo mount -o remount,exec,size=2G,mode=755 /run/user
           script: ./maintainers/scripts/travis-nox-review-pr.sh pr
         - os: osx
           osx_image: xcode7.3
