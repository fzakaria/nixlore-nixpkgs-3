From: "tbenst" <sol@tylerbenster.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] added cmtk
Date: Tue, 15 Jan 2019 23:17:14 +0000
Message-ID: <54016.patch.98f4961a1a2e@nixpkgs.nixlore.dev>
In-Reply-To: <54016@nixpkgs.nixlore.dev>
References: <54016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54016/commits/98f4961a1a2edb86f465ac8ec73a135eed279dab
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/biology/cmtk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/biology/cmtk/default.nix b/pkgs/applications/science/biology/cmtk/default.nix
index 0a7970b3ef8e..30116ea56f85 100644
--- a/pkgs/applications/science/biology/cmtk/default.nix
+++ b/pkgs/applications/science/biology/cmtk/default.nix
@@ -1,6 +1,6 @@
 {stdenv, fetchurl, cmake}:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation rec {
   name = "cmtk-3.3.1";
 
   src = fetchurl {
@@ -11,7 +11,7 @@ stdenv.mkDerivation {
 
   buildInputs = [cmake];
 
-  meta = {
+  meta = with stdenv.lib; {
     description     = "Computational Morphometry Toolkit ";
     longDescription = ''A software toolkit for computational morphometry of
       biomedical images, CMTK comprises a set of command line tools and a
