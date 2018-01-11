From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] guzzle_sphinx_theme: don't set name attribute anymore
Date: Thu, 11 Jan 2018 23:30:46 +0000
Message-ID: <33758.patch.30b6cd2df899@nixpkgs.nixlore.dev>
In-Reply-To: <33758@nixpkgs.nixlore.dev>
References: <33758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33758/commits/30b6cd2df899f0e662fe83842b2414392c49a165
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/guzzle_sphinx_theme/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/guzzle_sphinx_theme/default.nix b/pkgs/development/python-modules/guzzle_sphinx_theme/default.nix
index e0b36de56729..08b42b807999 100644
--- a/pkgs/development/python-modules/guzzle_sphinx_theme/default.nix
+++ b/pkgs/development/python-modules/guzzle_sphinx_theme/default.nix
@@ -1,11 +1,8 @@
 { stdenv, buildPythonPackage, sphinx, fetchPypi }:
 
-
 buildPythonPackage rec {
-  name = "${pname}-${version}";
   pname = "guzzle_sphinx_theme";
   version = "0.7.11";
-
   src = fetchPypi {
     inherit pname version;
     sha256 = "1rnkzrrsbnifn3vsb4pfaia3nlvgvw6ndpxp7lzjrh23qcwid34v";
