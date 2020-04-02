From: "Manuel Mendez" <mmendez534@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] j2cli: skip checkPhase
Date: Thu, 02 Apr 2020 19:35:28 +0000
Message-ID: <84128.patch.d3db6c3d17c1@nixpkgs.nixlore.dev>
In-Reply-To: <84128@nixpkgs.nixlore.dev>
References: <84128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84128/commits/d3db6c3d17c187b2a1677440ad9d2f7f436aef7a
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are no tests in the installed package so nothing to test.
---
 pkgs/development/python-modules/j2cli/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/j2cli/default.nix b/pkgs/development/python-modules/j2cli/default.nix
index c06c0b036290..b2b80e2766c7 100644
--- a/pkgs/development/python-modules/j2cli/default.nix
+++ b/pkgs/development/python-modules/j2cli/default.nix
@@ -1,7 +1,6 @@
 { stdenv
 , buildPythonPackage
 , fetchPypi
-, nose
 , jinja2
 , pyyaml
 , setuptools
@@ -16,7 +15,7 @@ buildPythonPackage rec {
     sha256 = "6f6f643b3fa5c0f72fbe9f07e246f8e138052b9f689e14c7c64d582c59709ae4";
   };
 
-  checkInputs = [ nose ];
+  doCheck = false; # tests aren't installed thus aren't found, so skip
   propagatedBuildInputs = [ jinja2 pyyaml setuptools ];
 
   meta = with stdenv.lib; {
