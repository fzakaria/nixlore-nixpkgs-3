From: "Daniel Vianna" <dmlvianna@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/25] fix pytest-watch for all Python versions
Date: Wed, 12 Jun 2019 02:04:40 +0000
Message-ID: <63007.patch.a3512ce3072a@nixpkgs.nixlore.dev>
In-Reply-To: <63007@nixpkgs.nixlore.dev>
References: <63007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63007/commits/a3512ce3072a496910c312109d2b59da2a94c69e
X-GitHub-Login: pasunboneleve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytest-watch/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-watch/default.nix b/pkgs/development/python-modules/pytest-watch/default.nix
index 83bbea618ae0..88b2944e3a17 100644
--- a/pkgs/development/python-modules/pytest-watch/default.nix
+++ b/pkgs/development/python-modules/pytest-watch/default.nix
@@ -9,7 +9,6 @@
 buildPythonPackage rec {
   pname = "pytest-watch";
   version = "4.2.0";
-  disabled = pythonOlder "3.5";
 
   src = fetchPypi {
     inherit pname version;
@@ -17,7 +16,7 @@ buildPythonPackage rec {
   };
 
   doCheck = true;
-  propagatedBuildInputs = with pythonPackages; [ colorama docopt pytest watchdog ];
+  buildInputs = with pythonPackages; [ colorama docopt pytest watchdog ];
   
   meta = with lib; {
     homepage = "https://github.com/joeyespo/pytest-watch";
