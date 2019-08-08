From: "Wael M. Nasreddine" <wael.nasreddine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] dask: disable the package for Python older than 3.5
Date: Thu, 08 Aug 2019 21:38:30 +0000
Message-ID: <66348.patch.ed898bf0f408@nixpkgs.nixlore.dev>
In-Reply-To: <66348@nixpkgs.nixlore.dev>
References: <66348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66348/commits/ed898bf0f408be6afc100ebdaf98db11908a7c26
X-GitHub-Login: pierothebear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dask/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/dask/default.nix b/pkgs/development/python-modules/dask/default.nix
index cd38c8f137c5..5ae749f93736 100644
--- a/pkgs/development/python-modules/dask/default.nix
+++ b/pkgs/development/python-modules/dask/default.nix
@@ -2,6 +2,7 @@
 , buildPythonPackage
 , fetchPypi
 , pytest
+, pythonOlder
 , cloudpickle
 , numpy
 , toolz
@@ -14,6 +15,8 @@ buildPythonPackage rec {
   pname = "dask";
   version = "1.2.2";
 
+  disabled = pythonOlder "3.5";
+
   src = fetchPypi {
     inherit pname version;
     sha256 = "5e7876bae2a01b355d1969b73aeafa23310febd8c353163910b73e93dc7e492c";
