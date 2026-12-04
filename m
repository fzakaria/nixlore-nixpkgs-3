From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] ragel*: use finalAttrs
Date: Fri, 04 Dec 2026 18:33:18 +0000
Message-ID: <597600.patch.fa33c5bb69f8@nixpkgs.nixlore.dev>
In-Reply-To: <597600@nixpkgs.nixlore.dev>
References: <597600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597600/commits/fa33c5bb69f8a88d8e8670d22fa241db1eaeb000
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/parsing/ragel/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/parsing/ragel/default.nix b/pkgs/development/tools/parsing/ragel/default.nix
index a67b48f93667..6cd1841407c7 100644
--- a/pkgs/development/tools/parsing/ragel/default.nix
+++ b/pkgs/development/tools/parsing/ragel/default.nix
@@ -17,12 +17,12 @@ let
       broken ? false,
       license,
     }:
-    stdenv.mkDerivation rec {
+    stdenv.mkDerivation (finalAttrs: {
       pname = "ragel";
       inherit version;
 
       src = fetchurl {
-        url = "https://www.colm.net/files/ragel/${pname}-${version}.tar.gz";
+        url = "https://www.colm.net/files/ragel/ragel-${finalAttrs.version}.tar.gz";
         inherit hash;
       };
 
@@ -52,7 +52,7 @@ let
         platforms = lib.platforms.unix;
         maintainers = with lib.maintainers; [ pSub ];
       };
-    };
+    });
 
 in
 
