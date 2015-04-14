From: "Tom Hunger" <tehunger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix buildPythonPackage overriding.
Date: Tue, 14 Apr 2015 16:56:28 +0000
Message-ID: <7381.patch.6a1de6d4a78b@nixpkgs.nixlore.dev>
In-Reply-To: <7381@nixpkgs.nixlore.dev>
References: <7381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7381/commits/6a1de6d4a78b68f1040b2353a618880689bcea00
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

makeOverridable takes a function and an argument, the parenthesis
caused there to be only one argument which works but cannot
be overridden.
---
 pkgs/top-level/python-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5f79ddea816d..b08641862e20 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14,7 +14,7 @@ let
 
   callPackage = pkgs.newScope self;
 
-  buildPythonPackage = makeOverridable (callPackage ../development/python-modules/generic { });
+  buildPythonPackage = makeOverridable callPackage ../development/python-modules/generic { };
 
   # Unique python version identifier
   pythonName =
