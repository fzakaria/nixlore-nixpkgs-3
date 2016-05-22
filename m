From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] khal: 0.7.0 -> 0.8.2
Date: Sun, 22 May 2016 16:35:00 +0000
Message-ID: <15625.patch.aa0d96134f0f@nixpkgs.nixlore.dev>
In-Reply-To: <15625@nixpkgs.nixlore.dev>
References: <15625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15625/commits/aa0d96134f0f5891906db4cc57a0f1e855cc40f8
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/khal/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/khal/default.nix b/pkgs/applications/misc/khal/default.nix
index e1786cc1b08d..0480531a6ca3 100644
--- a/pkgs/applications/misc/khal/default.nix
+++ b/pkgs/applications/misc/khal/default.nix
@@ -1,12 +1,12 @@
 { stdenv, fetchurl, pkgs, python3Packages }:
 
 python3Packages.buildPythonApplication rec {
-  version = "0.7.0";
+  version = "0.8.2";
   name = "khal-${version}";
 
   src = fetchurl {
     url = "mirror://pypi/k/khal/khal-${version}.tar.gz";
-    sha256 = "00llxj7cv31mjsx0j6zxmyi9s1q20yvfkn025xcy8cv1ylfwic66";
+    sha256 = "0ihclh3jsxhvq7azgdxbdzwbl7my30cdcg3g5ss5bpm4ivskrzzj";
   };
 
   propagatedBuildInputs = with python3Packages; [
@@ -23,6 +23,7 @@ python3Packages.buildPythonApplication rec {
     tzlocal
     urwid
     pkginfo
+    freezegun
   ];
   buildInputs = with python3Packages; [ setuptools_scm ];
 
