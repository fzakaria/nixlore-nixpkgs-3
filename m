From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] albert: use qtcharts from pkgs instead of from qt5
Date: Wed, 19 Dec 2018 17:58:20 +0000
Message-ID: <52532.patch.c6fd11261072@nixpkgs.nixlore.dev>
In-Reply-To: <52532@nixpkgs.nixlore.dev>
References: <52532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52532/commits/c6fd112610722b6087129eeb4ec07b98d78f7d3e
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As suggested by @Mic92
---
 pkgs/applications/misc/albert/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/albert/default.nix b/pkgs/applications/misc/albert/default.nix
index 1b6d4639fda4..39dae0db1250 100644
--- a/pkgs/applications/misc/albert/default.nix
+++ b/pkgs/applications/misc/albert/default.nix
@@ -1,6 +1,6 @@
 { mkDerivation, lib, fetchFromGitHub, makeWrapper, qtbase,
   qtdeclarative, qtsvg, qtx11extras, muparser, cmake, python3,
-  qt5 }:
+  qtcharts }:
 
 mkDerivation rec {
   pname = "albert";
@@ -16,7 +16,7 @@ mkDerivation rec {
 
   nativeBuildInputs = [ cmake makeWrapper ];
 
-  buildInputs = [ qtbase qtdeclarative qtsvg qtx11extras muparser python3 qt5.qtcharts ];
+  buildInputs = [ qtbase qtdeclarative qtsvg qtx11extras muparser python3 qtcharts ];
 
   enableParallelBuilding = true;
 
