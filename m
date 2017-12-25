From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] fixup! pythonPackages.milksnake: init at 0.1.1
Date: Mon, 25 Dec 2017 14:23:01 +0000
Message-ID: <33052.patch.68bffe9ceaae@nixpkgs.nixlore.dev>
In-Reply-To: <33052@nixpkgs.nixlore.dev>
References: <33052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33052/commits/68bffe9ceaae155165a76261ad39139eced1847f
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/milksnake/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/milksnake/default.nix b/pkgs/development/python-modules/milksnake/default.nix
index e210f256c083..d3290bfba180 100644
--- a/pkgs/development/python-modules/milksnake/default.nix
+++ b/pkgs/development/python-modules/milksnake/default.nix
@@ -1,16 +1,15 @@
-{ lib, python3Packages, buildPythonPackage, fetchurl }:
+{ lib, buildPythonPackage, fetchurl, cffi }:
 
 buildPythonPackage rec {
   pname = "milksnake";
   version = "0.1.1";
-  name = "${pname}-${version}";
 
   src = fetchurl {
     url = "https://pypi.python.org/packages/04/12/358c2c7a27f06a71d69e44a4b7f62411524c25e6c7284b5a0f757a9ba068/milksnake-0.1.1.zip";
     sha256 = "12bdyc2kjqpiq8wrbsk7ymcq2xdakri3bsvaqgsyzj33wyzbcwzy";
   };
 
-  buildInputs = with python3Packages; [
+  propagatedBuildInputs = [
    cffi
   ];
 
