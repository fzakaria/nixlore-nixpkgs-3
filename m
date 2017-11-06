From: "Michael Alan Dorman" <mdorman@ironicdesign.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.fuse: fix infinite recursion in expression
Date: Mon, 06 Nov 2017 23:38:40 +0000
Message-ID: <31340.patch.97f816dc56f4@nixpkgs.nixlore.dev>
In-Reply-To: <31340@nixpkgs.nixlore.dev>
References: <31340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31340/commits/97f816dc56f4205b3689011b8837bab889ff0474
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this resolves #31338.
---
 pkgs/top-level/python-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d76c836734c6..8cba91324a08 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8991,7 +8991,7 @@ in {
     };
   };
 
-  fuse = callPackage ../development/python-modules/python-fuse { };
+  fuse = callPackage ../development/python-modules/python-fuse { fuse = pkgs.fuse; };
 
   fusepy = buildPythonPackage rec {
     name = "fusepy-2.0.4";
