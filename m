From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] Improve expression after @jonringer's suggestions
Date: Thu, 22 Aug 2019 06:35:50 +0000
Message-ID: <67233.patch.ca3a4770b386@nixpkgs.nixlore.dev>
In-Reply-To: <67233@nixpkgs.nixlore.dev>
References: <67233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67233/commits/ca3a4770b386f6ebc8d11392414eec844ef2f51c
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/p2p/stig/default.nix           | 39 ++++++++++---------
 pkgs/top-level/all-packages.nix               |  2 +-
 2 files changed, 22 insertions(+), 19 deletions(-)

diff --git a/pkgs/applications/networking/p2p/stig/default.nix b/pkgs/applications/networking/p2p/stig/default.nix
index 5a6f41347560..f8de2b0446e7 100644
--- a/pkgs/applications/networking/p2p/stig/default.nix
+++ b/pkgs/applications/networking/p2p/stig/default.nix
@@ -1,16 +1,19 @@
-{ stdenv, lib, pkgs, python3 }:
+{ lib, fetchFromGitHub, python }:
 
-with python3.pkgs; buildPythonApplication rec {
+with python.pkgs; buildPythonApplication rec {
   pname = "stig";
-  version = "0.10.1a0";
+  version = "0.10.1a";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "1xi87kmnyfvdwwx6g6hdgzb6c0jwl98fpvhrg62py80x3j5qlc4a";
+  src = fetchFromGitHub {
+    owner = "rndusr";
+    repo = "stig";
+    rev = "v${version}";
+    sha256 = "076rlial6h1nhwdxf1mx5nf2zld5ci43cadj9wf8xms7zn8s6c8v";
   };
-  postUnpack = ''
-    substituteInPlace stig-${version}/setup.py \
-    --replace "urwidtrees>=1.0.3dev0" "urwidtrees"
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace "urwidtrees>=1.0.3dev0" "urwidtrees"
   '';
 
   propagatedBuildInputs = [
@@ -24,14 +27,15 @@ with python3.pkgs; buildPythonApplication rec {
     maxminddb
     setproctitle
   ];
-  # Currently, tests fail with:
-  # ```
-  # TypeError: don't know how to make test from: <stig.client.geoip.GeoIP object at 0x7ffff6594290>
-  # ```
-  # checkInputs = [
-    # asynctest
-  # ];
-  doCheck = false;
+
+  checkInputs = [
+    asynctest
+    pytest
+  ];
+
+  checkPhase = ''
+    pytest --exitfirst tests
+  '';
 
   meta = with lib; {
     description = "TUI and CLI for the BitTorrent client Transmission";
@@ -40,4 +44,3 @@ with python3.pkgs; buildPythonApplication rec {
     maintainers = with maintainers; [ doronbehar ];
   };
 }
-
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 67d9c7b2e0e9..bcad20ba7811 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16951,7 +16951,7 @@ in
 
   starship = callPackage ../tools/misc/starship { };
 
-  stig = callPackage ../applications/networking/p2p/stig { };
+  stig = callPackage ../applications/networking/p2p/stig { python = python3; };
 
   stix-otf = callPackage ../data/fonts/stix-otf { };
 
