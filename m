From: "Kevin Quick" <quick@sparq.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fetchgitrevision: add certs for accessing https remotes.
Date: Thu, 19 Oct 2017 07:14:22 +0000
Message-ID: <30569.patch.af049b05d9ee@nixpkgs.nixlore.dev>
In-Reply-To: <30569@nixpkgs.nixlore.dev>
References: <30569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30569/commits/af049b05d9ee536ba9d5655fb1d4edbe4eeb3d75
X-GitHub-Login: kquick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When the cert is not provided, the git operation for an https
repository (e.g. https://github.com) will fail with an SSL error
because the local signatures are not available.
---
 pkgs/build-support/fetchgitrevision/default.nix | 8 +++++---
 pkgs/top-level/all-packages.nix                 | 2 +-
 2 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/fetchgitrevision/default.nix b/pkgs/build-support/fetchgitrevision/default.nix
index e877648978d9..d0bc3fadcf07 100644
--- a/pkgs/build-support/fetchgitrevision/default.nix
+++ b/pkgs/build-support/fetchgitrevision/default.nix
@@ -1,10 +1,12 @@
-runCommand: git: repository: branch:
+runCommand: git: cacert: repository: branch:
   import (runCommand "head-revision"
-    { buildInputs = [ git ];
+    { buildInputs = [ git cacert ];
       dummy = builtins.currentTime;
     }
     ''
-      rev=$(git ls-remote ${repository} | grep "refs/${branch}$" | awk '{ print $1 }')
+      rev=$(git -c http.sslCAinfo=${cacert}/etc/ssl/certs/ca-bundle.crt \
+                ls-remote ${repository} | \
+            grep "refs/${branch}$" | awk '{ print $1 }')
       echo "[ \"$rev\" ]" > $out
       echo Latest revision in ${branch} is $rev
     '')
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a9a3674ee6c1..9322413fb941 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -151,7 +151,7 @@ with pkgs;
 
   fetchgitPrivate = callPackage ../build-support/fetchgit/private.nix { };
 
-  fetchgitrevision = import ../build-support/fetchgitrevision runCommand git;
+  fetchgitrevision = import ../build-support/fetchgitrevision runCommand git cacert;
 
   fetchgitLocal = callPackage ../build-support/fetchgitlocal { };
 
