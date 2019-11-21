From: "Elis Hirwing" <elis@hirwing.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] php74: 7.4.0RC6 -> 7.4.0
Date: Thu, 21 Nov 2019 22:01:54 +0000
Message-ID: <73883.patch.80b12a60dff9@nixpkgs.nixlore.dev>
In-Reply-To: <73883@nixpkgs.nixlore.dev>
References: <73883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73883/commits/80b12a60dff90bc43626cd6632437031f8ea476e
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://www.php.net/ChangeLog-7.php#7.4.0
---
 pkgs/development/interpreters/php/default.nix | 15 ++++-----------
 1 file changed, 4 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
index 373cbae262a7..97d5c0aabe8d 100644
--- a/pkgs/development/interpreters/php/default.nix
+++ b/pkgs/development/interpreters/php/default.nix
@@ -270,15 +270,8 @@ in {
     extraPatches = optional stdenv.isDarwin ./php73-darwin-isfinite.patch;
   };
 
-  php74 = let
-    version = "7.4.0RC6";
-    sha256 = "1q20ax5mphypq7dwxd509lzca6m0rcxkzmcbkc6kg4bw6gvnjkyv";
-  in (generic {
-    inherit version sha256;
-  }).overrideAttrs(oa: {
-    src = fetchurl {
-      url = "https://downloads.php.net/~derick/php-${version}.tar.bz2";
-      inherit sha256;
-    };
-  });
+  php74 = generic {
+    version = "7.4.0";
+    sha256 = "1h01bahvcm9kgm5jqhm2j9k9d4q4rpfkkpqk00c47rirdblnn85z";
+  };
 }
