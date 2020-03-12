From: "Gabriel Ebner" <gebner@gebner.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] Revert "buildPythonPackage: always add interpreter to passthru"
Date: Thu, 12 Mar 2020 10:06:29 +0000
Message-ID: <82392.patch.1e38e7bec9fd@nixpkgs.nixlore.dev>
In-Reply-To: <82392@nixpkgs.nixlore.dev>
References: <82392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82392/commits/1e38e7bec9fd502781465230fdd45e07023e0f26
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 40c012bc855b1e9f96df8cc2186a91332be2d3e6.
---
 pkgs/top-level/python-packages.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1660e890e156..5548f8c75a7d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -78,7 +78,6 @@ let
       # Use passthru in order to prevent rebuilds when possible.
       passthru = (oldAttrs.passthru or {})// {
         pythonModule = python;
-        inherit python;
         pythonPath = [ ]; # Deprecated, for compatibility.
         requiredPythonModules = requiredPythonModules drv.propagatedBuildInputs;
       };
@@ -93,7 +92,6 @@ let
         # used by `nix-env`.
         name = removePythonPrefix oldAttrs.name;
         pythonModule = false;
-        inherit python;
       };
     });
 
