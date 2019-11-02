From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] minecraft-overviewer: init at 0.14.40
Date: Sat, 02 Nov 2019 13:23:04 +0000
Message-ID: <62949.c549043352@nixpkgs.nixlore.dev>
In-Reply-To: <62949@nixpkgs.nixlore.dev>
References: <62949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62949#issuecomment-549043352
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated it to latest version because of an incompatibility with some blocks ID

Here is the patch if you want to apply it:
```
From f3ebb946bf2de5282f3c761c328866fae396e464 Mon Sep 17 00:00:00 2001
From: nyanloutre <paul@nyanlout.re>
Date: Sat, 2 Nov 2019 14:21:02 +0100
Subject: [PATCH] minecraft-overviewer: 0.14.40 -> 0.14.85

---
 pkgs/games/minecraft-overviewer/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/games/minecraft-overviewer/default.nix b/pkgs/games/minecraft-overviewer/default.nix
index ace5e557d0c..6e6fc1efc87 100644
--- a/pkgs/games/minecraft-overviewer/default.nix
+++ b/pkgs/games/minecraft-overviewer/default.nix
@@ -1,16 +1,16 @@
-{ buildPythonApplication, pillow, numpy, pkgconfig, fetchurl, lib }:
+{ buildPythonApplication, pillow, numpy, networkx, pkgconfig, fetchurl, lib }:
 
 buildPythonApplication rec {
   pname = "minecraft-overviewer";
-  version = "0.14.40";
+  version = "0.14.85";
 
-  propagatedBuildInputs = [ pillow numpy ];
+  propagatedBuildInputs = [ pillow numpy networkx ];
 
   nativeBuildInputs = [ pkgconfig ];
 
   src = fetchurl {
-    url = "https://overviewer.org/builds/src/42/overviewer-${version}.tar.gz";
-    sha256 = "0881sgr1c57jm9hhjzldbzksxmfvvzcl0isz80byyypg4x6rl22w";
+    url = "https://overviewer.org/builds/src/${toString (lib.strings.toInt (lib.versions.patch version) - 1)}/overviewer-${version}.tar.gz";
+    sha256 = "0jpw7lnb7v5gklqk9s7h08ibvy0a6475hgr8ajg2mzqqqybvjbxz";
   };
 
   patches = [ ./no-chmod.patch ];
-- 
2.23.0
```
