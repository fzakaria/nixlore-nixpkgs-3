From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix ruby path in gitAndTools.hub
Date: Sat, 18 Oct 2014 03:30:39 +0000
Message-ID: <4575.patch.671f1e92fc2c@nixpkgs.nixlore.dev>
In-Reply-To: <4575@nixpkgs.nixlore.dev>
References: <4575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4575/commits/671f1e92fc2cf30292e18a1c0c27a1d8f5163c50
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/git-and-tools/default.nix | 2 +-
 .../version-management/git-and-tools/hub/default.nix           | 3 ++-
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/version-management/git-and-tools/default.nix b/pkgs/applications/version-management/git-and-tools/default.nix
index 4cabe3a4e2ab..cee177f33383 100644
--- a/pkgs/applications/version-management/git-and-tools/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/default.nix
@@ -74,7 +74,7 @@ rec {
 
   hub = import ./hub {
     inherit (rubyLibs) rake;
-    inherit stdenv fetchurl groff makeWrapper;
+    inherit stdenv fetchurl groff ruby makeWrapper;
   };
 
   gitFastExport = import ./fast-export {
diff --git a/pkgs/applications/version-management/git-and-tools/hub/default.nix b/pkgs/applications/version-management/git-and-tools/hub/default.nix
index 8d578c2b4660..7023f318cc6f 100644
--- a/pkgs/applications/version-management/git-and-tools/hub/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/hub/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, groff, rake, makeWrapper }:
+{ stdenv, fetchurl, groff, ruby, rake, makeWrapper }:
 
 stdenv.mkDerivation rec {
   name = "hub-${version}";
@@ -12,6 +12,7 @@ stdenv.mkDerivation rec {
   buildInputs = [ rake makeWrapper ];
 
   installPhase = ''
+    sed -i s,/usr/bin/ruby,${ruby}/bin/ruby,g lib/hub/standalone.rb
     rake install "prefix=$out"
   '';
 
