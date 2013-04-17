From: "Zef Hemel" <zef@zef.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Now using callPackage.
Date: Wed, 17 Apr 2013 17:39:49 +0000
Message-ID: <468.patch.a5e11c08bb9c@nixpkgs.nixlore.dev>
In-Reply-To: <468@nixpkgs.nixlore.dev>
References: <468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468/commits/a5e11c08bb9c8d61288d7b6d6ee968231b670a2e
X-GitHub-Login: zefhemel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fd8186db5896..eac6d002a683 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9194,8 +9194,6 @@ let
 
   bullet = callPackage ../development/libraries/bullet {};
 
-  dart = import ../development/interpreters/dart {
-    inherit stdenv fetchurl;
-  };
+  dart = callPackage ../development/interpreters/dart { };
 
 }; in pkgs
