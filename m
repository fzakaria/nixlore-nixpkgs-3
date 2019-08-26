From: "blargg" <tomjankauski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tiled: use qt5's mkDerivation
Date: Mon, 26 Aug 2019 13:39:56 +0000
Message-ID: <67504.patch.ff1839bb2625@nixpkgs.nixlore.dev>
In-Reply-To: <67504@nixpkgs.nixlore.dev>
References: <67504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67504/commits/ff1839bb26257fbb69e509640d62e17dba6e7b79
X-GitHub-Login: blargg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See #65399
---
 pkgs/applications/editors/tiled/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/tiled/default.nix b/pkgs/applications/editors/tiled/default.nix
index 4fa93d78235e..b0b80a4ec001 100644
--- a/pkgs/applications/editors/tiled/default.nix
+++ b/pkgs/applications/editors/tiled/default.nix
@@ -1,7 +1,7 @@
-{ stdenv, fetchFromGitHub, pkgconfig, qmake
+{ stdenv, mkDerivation, fetchFromGitHub, pkgconfig, qmake
 , python, qtbase, qttools }:
 
-stdenv.mkDerivation rec {
+mkDerivation rec {
   pname = "tiled";
   version = "1.2.4";
 
