From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pythonPackages.uproot: fix tests on python27
Date: Wed, 19 Jun 2019 00:31:14 +0000
Message-ID: <63490.patch.d56accc4f6b5@nixpkgs.nixlore.dev>
In-Reply-To: <63490@nixpkgs.nixlore.dev>
References: <63490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63490/commits/d56accc4f6b57bf1c094772a9d79e81b13bd1581
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/uproot/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/uproot/default.nix b/pkgs/development/python-modules/uproot/default.nix
index 6ea96c63aa04..9387ba778016 100644
--- a/pkgs/development/python-modules/uproot/default.nix
+++ b/pkgs/development/python-modules/uproot/default.nix
@@ -1,5 +1,6 @@
-{ lib, fetchPypi, buildPythonPackage
+{ lib, fetchPypi, buildPythonPackage, isPy27
 , awkward
+, backports_lzma
 , cachetools
 , lz4
 , pytestrunner
@@ -30,7 +31,7 @@ buildPythonPackage rec {
     pytest
     requests
     xxhash
-  ];
+  ] ++ lib.optional isPy27 backports_lzma;
 
   propagatedBuildInputs = [
     numpy
