From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.tweepy: fix build
Date: Thu, 31 Dec 2026 16:12:41 +0000
Message-ID: <609884.patch.b21f479a3849@nixpkgs.nixlore.dev>
In-Reply-To: <609884@nixpkgs.nixlore.dev>
References: <609884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609884/commits/b21f479a38498064b2625f9623b2efe64461b63f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231161241.tXH_hyysO_OxgNysu34UIjGGbWjOmdnIFs0vZGRlDCI@z>

---
 pkgs/development/python-modules/tweepy/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tweepy/default.nix b/pkgs/development/python-modules/tweepy/default.nix
index 2c21ee717a1f..ec0dc850dd08 100644
--- a/pkgs/development/python-modules/tweepy/default.nix
+++ b/pkgs/development/python-modules/tweepy/default.nix
@@ -4,7 +4,7 @@
   async-lru,
   buildPythonPackage,
   fetchFromGitHub,
-  flit-core,
+  flit-core_3,
   oauthlib,
   pytestCheckHook,
   requests-oauthlib,
@@ -24,7 +24,9 @@ buildPythonPackage rec {
     hash = "sha256-Jr/62vXxBIiZGQeM5bbqnHDP9GCxrbJmCF2oiYglLbE=";
   };
 
-  build-system = [ flit-core ];
+  pythonRelaxDeps = [ "oauthlib" ];
+
+  build-system = [ flit-core_3 ];
 
   dependencies = [
     oauthlib
