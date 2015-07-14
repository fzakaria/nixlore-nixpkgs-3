From: "John Chee" <cheecheeo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tribler: strip pngs
Date: Tue, 14 Jul 2015 04:31:59 +0000
Message-ID: <8810.patch.d896cf62772a@nixpkgs.nixlore.dev>
In-Reply-To: <8810@nixpkgs.nixlore.dev>
References: <8810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8810/commits/d896cf62772a7cd019c7eb7695d0fd34a6115ef8
X-GitHub-Login: cheecheeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This prevents libpng exceptions from being thrown.

Upstream pull request: https://github.com/Tribler/tribler/pull/1561

cc: @vcunat @pSub
---
 pkgs/applications/networking/p2p/tribler/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/p2p/tribler/default.nix b/pkgs/applications/networking/p2p/tribler/default.nix
index fed8f8ad31ff..a96d0f9cc673 100644
--- a/pkgs/applications/networking/p2p/tribler/default.nix
+++ b/pkgs/applications/networking/p2p/tribler/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, pythonPackages, makeWrapper, nettools, libtorrentRasterbar
+{ stdenv, fetchurl, pythonPackages, makeWrapper, nettools, libtorrentRasterbar, imagemagick
 , enablePlayer ? false, vlc ? null }:
 
 
@@ -15,6 +15,7 @@ stdenv.mkDerivation rec {
     pythonPackages.python
     pythonPackages.wrapPython
     makeWrapper
+    imagemagick
   ];
 
   pythonPath = [
@@ -36,6 +37,7 @@ stdenv.mkDerivation rec {
 
   installPhase =
     ''
+      find . -name '*.png' -exec convert -strip {} {} \;
       # Nasty hack; call wrapPythonPrograms to set program_PYTHONPATH.
       wrapPythonPrograms
 
