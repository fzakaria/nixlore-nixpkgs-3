From: "gnidorah" <gnidorah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openjk: use gcc9
Date: Sun, 19 Apr 2020 08:19:07 +0000
Message-ID: <85538.patch.7cbd8fb9945d@nixpkgs.nixlore.dev>
In-Reply-To: <85538@nixpkgs.nixlore.dev>
References: <85538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85538/commits/7cbd8fb9945ddd404fb22ca53263fa8d927a3b47
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ad4bb9f8a97e..ce0db3b2d9c4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23609,10 +23609,7 @@ in
 
   openclonk = callPackage ../games/openclonk { };
 
-  openjk = callPackage ../games/openjk {
-    # segfaults when built with gcc9
-    stdenv = gcc8Stdenv;
-  };
+  openjk = callPackage ../games/openjk { };
 
   openmw = libsForQt5.callPackage ../games/openmw { };
 
