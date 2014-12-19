From: "Daniel Bergey" <bergey@alum.mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] include version number in name
Date: Fri, 19 Dec 2014 19:33:45 +0000
Message-ID: <5401.patch.79c8cc4bf42d@nixpkgs.nixlore.dev>
In-Reply-To: <5401@nixpkgs.nixlore.dev>
References: <5401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5401/commits/79c8cc4bf42d103475dd41a4d6a48bff3d975f77
X-GitHub-Login: bergey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

league provides no version number, so use date
---
 pkgs/data/fonts/gyre/default.nix                    | 6 ++++--
 pkgs/data/fonts/league-of-moveable-type/default.nix | 4 +++-
 2 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/data/fonts/gyre/default.nix b/pkgs/data/fonts/gyre/default.nix
index 2fc94f8f355d..46b947ce77a2 100644
--- a/pkgs/data/fonts/gyre/default.nix
+++ b/pkgs/data/fonts/gyre/default.nix
@@ -1,8 +1,10 @@
 {stdenv, fetchurl, unzip}:
 
 stdenv.mkDerivation rec {
-  name = "gyre-fonts";
-
+  baseName = "gyre-fonts";
+  version = "2.005";
+  name="${baseName}-${version}";
+  
   src = fetchurl {
     url = "http://www.gust.org.pl/projects/e-foundry/tex-gyre/whole/tg-2.005otf.zip";
     sha256 = "0kph9l3g7jb2bpmxdbdg5zl56wacmnvdvsdn7is1gc750sqvsn31";
diff --git a/pkgs/data/fonts/league-of-moveable-type/default.nix b/pkgs/data/fonts/league-of-moveable-type/default.nix
index 6de7d44ff52c..c592ac2d38b8 100644
--- a/pkgs/data/fonts/league-of-moveable-type/default.nix
+++ b/pkgs/data/fonts/league-of-moveable-type/default.nix
@@ -1,7 +1,9 @@
 {stdenv, fetchurl, unzip}:
 
 stdenv.mkDerivation rec {
-  name = "league-of-moveable-type";
+  baseName = "league-of-moveable-type";
+  version = "2014-12";
+  name="${baseName}-${version}";
 
   srcs = [(fetchurl {
     url = "https://www.theleagueofmoveabletype.com/league-gothic/download";
