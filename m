From: "Shea Levy" <shea@shealevy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Remove travis builds.
Date: Tue, 06 Sep 2016 22:22:58 +0000
Message-ID: <18376.patch.35b83d3d4835@nixpkgs.nixlore.dev>
In-Reply-To: <18376@nixpkgs.nixlore.dev>
References: <18376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18376/commits/35b83d3d48356f155fabd28603022bcf255982d2
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They are very unreliable and produce a lot of meaningless noise.
---
 .travis.yml | 22 ----------------------
 1 file changed, 22 deletions(-)
 delete mode 100644 .travis.yml

diff --git a/.travis.yml b/.travis.yml
deleted file mode 100644
index e1cc9890df25..000000000000
--- a/.travis.yml
+++ /dev/null
@@ -1,22 +0,0 @@
-language: nix
-matrix:
-    include:
-        - os: linux
-          sudo: false
-          script:
-              - ./maintainers/scripts/travis-nox-review-pr.sh nixpkgs-verify nixpkgs-manual nixpkgs-tarball
-              - ./maintainers/scripts/travis-nox-review-pr.sh nixos-options nixos-manual
-        - os: linux
-          sudo: required
-          dist: trusty
-          before_script:
-              - sudo mount -o remount,exec,size=2G,mode=755 /run/user
-          script: ./maintainers/scripts/travis-nox-review-pr.sh nox pr
-        - os: osx
-          osx_image: xcode7.3
-          script: ./maintainers/scripts/travis-nox-review-pr.sh nox pr
-git:
-    depth: 1
-env:
-    global:
-        - GITHUB_TOKEN=5edaaf1017f691ed34e7f80878f8f5fbd071603f
