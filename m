From: "Marek Mahut" <marek.mahut@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qdirstat: use qt5's mkDerivation
Date: Tue, 06 Aug 2019 00:30:07 +0000
Message-ID: <66142.patch.be81b5db1d4b@nixpkgs.nixlore.dev>
In-Reply-To: <66142@nixpkgs.nixlore.dev>
References: <66142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66142/commits/be81b5db1d4b441010eb65be620628b5920cda00
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/qdirstat/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/qdirstat/default.nix b/pkgs/applications/misc/qdirstat/default.nix
index 61df8f612fcf..4d2040212472 100644
--- a/pkgs/applications/misc/qdirstat/default.nix
+++ b/pkgs/applications/misc/qdirstat/default.nix
@@ -1,10 +1,10 @@
 { stdenv, fetchFromGitHub, qmake
 , coreutils, xdg_utils, bash
-, makeWrapper, perlPackages }:
+, makeWrapper, perlPackages, mkDerivation }:
 
 let
   version = "1.6";
-in stdenv.mkDerivation rec {
+in mkDerivation rec {
   name = "qdirstat-${version}";
 
   src = fetchFromGitHub {
