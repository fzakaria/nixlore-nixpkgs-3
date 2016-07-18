From: "Matthew Justin Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Update .travis.yml
Date: Mon, 18 Jul 2016 20:05:54 +0000
Message-ID: <17075.patch.9d5fd4af8c3b@nixpkgs.nixlore.dev>
In-Reply-To: <17075@nixpkgs.nixlore.dev>
References: <17075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17075/commits/9d5fd4af8c3bff7b97de11063276abba15370070
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .travis.yml | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/.travis.yml b/.travis.yml
index bc991bbf1994..306833752ed8 100644
--- a/.travis.yml
+++ b/.travis.yml
@@ -12,7 +12,7 @@ matrix:
               - sudo apt-get -qqy autoremove
               - sudo apt-get -qqy clean
               - sudo rm -rf /opt/
-              - mkdir $HOME/tmp/
+              - sudo mount -o remount,size=4G /run/user
           sudo: required
           dist: trusty
           script: ./maintainers/scripts/travis-nox-review-pr.sh pr
@@ -24,4 +24,3 @@ git:
 env:
     global:
         - GITHUB_TOKEN=5edaaf1017f691ed34e7f80878f8f5fbd071603f
-        - TMPDIR=$HOME/tmp/
