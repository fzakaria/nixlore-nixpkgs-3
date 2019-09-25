From: "Enno Lohmeier" <enno@nerdworks.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.fints: add implicit setuptools dependency
Date: Wed, 25 Sep 2019 09:11:25 +0000
Message-ID: <69411.patch.685ebc905f05@nixpkgs.nixlore.dev>
In-Reply-To: <69411@nixpkgs.nixlore.dev>
References: <69411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69411/commits/685ebc905f058243fbbc8ced40db1718868c22b9
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fints/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/fints/default.nix b/pkgs/development/python-modules/fints/default.nix
index f780c76fd6d5..a9867eac6181 100644
--- a/pkgs/development/python-modules/fints/default.nix
+++ b/pkgs/development/python-modules/fints/default.nix
@@ -4,6 +4,7 @@
 , pytest
 , requests
 , sepaxml
+, setuptools
 }:
 
 buildPythonPackage rec {
@@ -23,7 +24,7 @@ buildPythonPackage rec {
       --replace 'sepaxml==2.0.*' 'sepaxml~=2.0'
   '';
 
-  propagatedBuildInputs = [ requests mt-940 sepaxml bleach ];
+  propagatedBuildInputs = [ requests mt-940 sepaxml bleach setuptools ];
 
   checkInputs = [ pytest ];
 
