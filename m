From: "Daniel Zinn" <q@qew.dynalias.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tweak
Date: Thu, 19 Jun 2014 11:42:15 +0000
Message-ID: <3016.patch.01bbc6136480@nixpkgs.nixlore.dev>
In-Reply-To: <3016@nixpkgs.nixlore.dev>
References: <3016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3016/commits/01bbc613648008b2b54b9405b6c159cfac42f815
X-GitHub-Login: danielzinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4695ee5b7386..b17a38ad1f06 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -821,7 +821,7 @@ let
 
   cron = callPackage ../tools/system/cron { };
 
-  cudatoolkit = callPackage ../development/compilers/cudatoolkit/5.5.nix {
+  cudatoolkit5 = callPackage ../development/compilers/cudatoolkit/5.5.nix {
     python = python26;
   };
 
@@ -829,6 +829,8 @@ let
     python = python26;
   };
 
+  cudatoolkit = cudatoolkit5;
+
   curl = callPackage ../tools/networking/curl rec {
     fetchurl = fetchurlBoot;
     zlibSupport = true;
