From: "Moritz Ulrich" <moritz@tarn-vedra.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] Pass chickenEggs as a parameter to egg2nix.
Date: Mon, 27 Oct 2014 11:52:52 +0000
Message-ID: <4682.patch.710765f9d944@nixpkgs.nixlore.dev>
In-Reply-To: <4682@nixpkgs.nixlore.dev>
References: <4682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4682/commits/710765f9d94442c49dfb43f496f89139064972f7
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those eggs are specific to egg2nix - it's unwise to make them public.
---
 pkgs/top-level/all-packages.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 77d489b9b0d2..dd389e6c6504 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2799,8 +2799,9 @@ let
     bootstrap-chicken = chicken.override { bootstrap-chicken = null; }; 
   };
 
-  chickenEggs = callPackage ../development/tools/egg2nix/chicken-eggs.nix { };
-  egg2nix = callPackage ../development/tools/egg2nix {};
+  egg2nix = callPackage ../development/tools/egg2nix {
+    chickenEggs = callPackage ../development/tools/egg2nix/chicken-eggs.nix { };
+  };
 
   ccl = builderDefsPackage ../development/compilers/ccl {};
 
