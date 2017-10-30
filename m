From: "Falco Peijnenburg" <falco@lumiguide.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchgitrevision: removed
Date: Mon, 30 Oct 2017 17:41:37 +0000
Message-ID: <30986.patch.3004b6f150b0@nixpkgs.nixlore.dev>
In-Reply-To: <30986@nixpkgs.nixlore.dev>
References: <30986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30986/commits/3004b6f150b01af1e4f856097a67ade76c7c949f
X-GitHub-Login: FPtje
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't work and was last referred to in 5553546c212152a9cea72e1398b088cda78c7b8b
---
 pkgs/build-support/fetchgitrevision/default.nix | 10 ----------
 pkgs/top-level/all-packages.nix                 |  2 --
 2 files changed, 12 deletions(-)
 delete mode 100644 pkgs/build-support/fetchgitrevision/default.nix

diff --git a/pkgs/build-support/fetchgitrevision/default.nix b/pkgs/build-support/fetchgitrevision/default.nix
deleted file mode 100644
index e877648978d9..000000000000
--- a/pkgs/build-support/fetchgitrevision/default.nix
+++ /dev/null
@@ -1,10 +0,0 @@
-runCommand: git: repository: branch:
-  import (runCommand "head-revision"
-    { buildInputs = [ git ];
-      dummy = builtins.currentTime;
-    }
-    ''
-      rev=$(git ls-remote ${repository} | grep "refs/${branch}$" | awk '{ print $1 }')
-      echo "[ \"$rev\" ]" > $out
-      echo Latest revision in ${branch} is $rev
-    '')
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 04e35a02d81c..2a96fbe66228 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -144,8 +144,6 @@ with pkgs;
 
   fetchgitPrivate = callPackage ../build-support/fetchgit/private.nix { };
 
-  fetchgitrevision = import ../build-support/fetchgitrevision runCommand git;
-
   fetchgitLocal = callPackage ../build-support/fetchgitlocal { };
 
   fetchmtn = callPackage ../build-support/fetchmtn (config.fetchmtn or {});
