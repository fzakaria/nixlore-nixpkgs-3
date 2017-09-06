From: "James D. Trotter" <james@simula.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] scitools: Use fetchFromGitHub
Date: Wed, 06 Sep 2017 20:06:10 +0000
Message-ID: <29059.patch.d8dbc6d16cfc@nixpkgs.nixlore.dev>
In-Reply-To: <29059@nixpkgs.nixlore.dev>
References: <29059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29059/commits/d8dbc6d16cfc4e9f17eebccf3f2ac083033360f4
X-GitHub-Login: jamtrott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scitools/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/scitools/default.nix b/pkgs/development/python-modules/scitools/default.nix
index de319ed016be..c48a0c12d0dc 100644
--- a/pkgs/development/python-modules/scitools/default.nix
+++ b/pkgs/development/python-modules/scitools/default.nix
@@ -1,13 +1,15 @@
-{lib, fetchurl, python, buildPythonPackage, numpy, matplotlib}:
+{stdenv, fetchFromGitHub, python, buildPythonPackage, numpy, matplotlib}:
 
 buildPythonPackage rec {
   pname = "scitools";
   version = "0.9.0";
   name = "${pname}-${version}";
 
-  src = fetchurl {
-    url = "https://github.com/hplgit/scitools/archive/scitools-${version}.tar.gz";
-    sha256 = "1aj3i56aim542krynza46plxbci7dfhq9rq7hwfw4946rjbm3klc";
+  src = fetchFromGitHub {
+    owner = "hplgit";
+    repo = "scitools";
+    rev = "${name}";
+    sha256 = "07yxbc7spr7vy72lg3czv4r4q2f0wq17vszlnsfmsb2ix8jajp4d";
   };
 
   buildInputs = [ matplotlib ];
