From: "Ilya Kolpakov" <ilya.kolpakov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] pymc3: disabled for python<3.5
Date: Sat, 28 Apr 2018 19:12:51 +0000
Message-ID: <39660.patch.6237aef017e2@nixpkgs.nixlore.dev>
In-Reply-To: <39660@nixpkgs.nixlore.dev>
References: <39660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39660/commits/6237aef017e2887e7e3c993710cade09427b55cc
X-GitHub-Login: 1pakch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pymc3/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pymc3/default.nix b/pkgs/development/python-modules/pymc3/default.nix
index 78ab9df8394d..308958abb6d0 100644
--- a/pkgs/development/python-modules/pymc3/default.nix
+++ b/pkgs/development/python-modules/pymc3/default.nix
@@ -1,6 +1,7 @@
 { lib
 , fetchPypi
 , buildPythonPackage
+, pythonOlder
 , Theano
 , pandas
 , patsy
@@ -17,6 +18,7 @@
 buildPythonPackage rec {
   pname = "pymc3";
   version = "3.2";
+  disabled = pythonOlder "3.5";
 
   src = fetchPypi {
     inherit pname version;
