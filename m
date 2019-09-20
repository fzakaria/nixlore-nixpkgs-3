From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Fix issues from review
Date: Fri, 20 Sep 2019 11:45:29 +0000
Message-ID: <69148.patch.6ed6b8ea8259@nixpkgs.nixlore.dev>
In-Reply-To: <69148@nixpkgs.nixlore.dev>
References: <69148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69148/commits/6ed6b8ea8259e8c8130be337ccdf56388e7feabc
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/komodo-python-dbgp/default.nix | 1 -
 pkgs/top-level/all-packages.nix                       | 4 ++--
 2 files changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/komodo-python-dbgp/default.nix b/pkgs/development/tools/komodo-python-dbgp/default.nix
index 0eb47ed571c0..89267a10efc4 100644
--- a/pkgs/development/tools/komodo-python-dbgp/default.nix
+++ b/pkgs/development/tools/komodo-python-dbgp/default.nix
@@ -1,6 +1,5 @@
 {
   stdenv,
-  fetchFromGitHub,
   pythonPackages
 }:
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 92a70199f7cd..b70d94d9869e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18301,8 +18301,6 @@ in
 
   das_watchdog = callPackage ../tools/system/das_watchdog { };
 
-  komodo-python-dbgp = callPackage ../development/tools/komodo-python-dbgp {};
-
   dbvisualizer = callPackage ../applications/misc/dbvisualizer {};
 
   dd-agent = callPackage ../tools/networking/dd-agent/5.nix { };
@@ -24549,6 +24547,8 @@ in
 
   kompose = callPackage ../applications/networking/cluster/kompose { };
 
+  komodo-python-dbgp = callPackage ../development/tools/komodo-python-dbgp {};
+
   kontemplate = callPackage ../applications/networking/cluster/kontemplate { };
 
   inherit (callPackage ../applications/networking/cluster/kops {})
