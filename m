From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/31] python foursuite: move callPackage to python-packages.nix
Date: Wed, 09 Dec 2015 09:11:12 +0000
Message-ID: <11572.patch.7a8671a90525@nixpkgs.nixlore.dev>
In-Reply-To: <11572@nixpkgs.nixlore.dev>
References: <11572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11572/commits/7a8671a905254dd93f738cae5cc42139be29b9ec
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix    | 3 +--
 pkgs/top-level/python-packages.nix | 2 ++
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index caba5a48b54d..332dd983f0af 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9011,9 +9011,8 @@ let
     self = pypyPackages;
   });
 
-  foursuite = callPackage ../development/python-modules/4suite { };
-
   bsddb3 = callPackage ../development/python-modules/bsddb3 { };
+  foursuite = pythonPackages.foursuite;
 
 
   ecdsa = pythonPackages.ecdsa;
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d84da0312e3c..b836b90907a8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7628,6 +7628,8 @@ in modules // {
     };
   });
 
+  foursuite = callPackage ../development/python-modules/4suite {};
+
   fs = buildPythonPackage rec {
     name = "fs-0.5.0";
 
