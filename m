From: "Florian Friesdorf" <flo@chaoflow.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/47] fix python module builder
Date: Wed, 05 Dec 2012 10:59:33 +0000
Message-ID: <206.patch.ccb5d0fc1972@nixpkgs.nixlore.dev>
In-Reply-To: <206@nixpkgs.nixlore.dev>
References: <206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206/commits/ccb5d0fc19729a0b25cd550086320e76e6b1da69
X-GitHub-Login: chaoflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/generic/builder.sh | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/python-modules/generic/builder.sh b/pkgs/development/python-modules/generic/builder.sh
index 52b66aaf6a67..43ad139fe74d 100644
--- a/pkgs/development/python-modules/generic/builder.sh
+++ b/pkgs/development/python-modules/generic/builder.sh
@@ -1,10 +1,6 @@
 source $stdenv/setup
 
 # do not allow distutils to make downloads, whatever install command is used
-export PYTHONPATH="${setuptools}/lib/${python.libPrefix}:$PYTHONPATH"
 export PYTHONPATH="${offlineDistutils}/lib/${python.libPrefix}:$PYTHONPATH"
 
-# enable pth files for dependencies
-export PYTHONPATH="${site}/lib/${python.libPrefix}/site-packages:$PYTHONPATH"
-
 genericBuild
