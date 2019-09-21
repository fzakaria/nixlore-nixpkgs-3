From: "Christoph Neidahl" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] palemoon: switch to gcc7
Date: Sat, 21 Sep 2019 10:45:56 +0000
Message-ID: <69206.patch.de469b1ec503@nixpkgs.nixlore.dev>
In-Reply-To: <69206@nixpkgs.nixlore.dev>
References: <69206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69206/commits/de469b1ec503382dcd62d79033910f96fc109bd8
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Documentation for building Pale Moon 28 says that GCC7 is "strongly recommended".
---
 pkgs/top-level/all-packages.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 30944855831d..35b998365c80 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19859,8 +19859,9 @@ in
   osquery = callPackage ../tools/system/osquery { };
 
   palemoon = callPackage ../applications/networking/browsers/palemoon {
-    # https://forum.palemoon.org/viewtopic.php?f=57&t=15296#p111146
-    stdenv = gcc49Stdenv;
+    # https://www.palemoon.org/sourcecode.shtml
+    # gcc7 preferred for version 28.x
+    stdenv = gcc7Stdenv;
   };
 
   pamix = callPackage ../applications/audio/pamix { };
