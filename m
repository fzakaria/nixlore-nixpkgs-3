From: "Matthew Justin Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Update .travis.yml
Date: Mon, 18 Jul 2016 20:05:52 +0000
Message-ID: <17075.patch.0f748a555d58@nixpkgs.nixlore.dev>
In-Reply-To: <17075@nixpkgs.nixlore.dev>
References: <17075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17075/commits/0f748a555d58df8fc1f9f0874f0e9e7c9bee9d82
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .travis.yml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/.travis.yml b/.travis.yml
index f1d0a96dd853..b77224e0229e 100644
--- a/.travis.yml
+++ b/.travis.yml
@@ -12,6 +12,7 @@ matrix:
               - sudo apt-get -qqy autoremove
               - sudo apt-get -qqy clean
               - sudo rm -rf /opt/
+              - mkdir $HOME/tmp/
           sudo: required
           dist: trusty
           script: ./maintainers/scripts/travis-nox-review-pr.sh pr
@@ -23,3 +24,4 @@ git:
 env:
     global:
         - GITHUB_TOKEN=5edaaf1017f691ed34e7f80878f8f5fbd071603f
+        - TMPDIR=/home/travis/tmp/
