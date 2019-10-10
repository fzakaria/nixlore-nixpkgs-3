From: "Markus Schmidl" <markus.schmidl@mailbox.tu-dresden.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.rcfile: do not run tests
Date: Thu, 10 Oct 2019 18:36:21 +0000
Message-ID: <70925.patch.472380979d8d@nixpkgs.nixlore.dev>
In-Reply-To: <70925@nixpkgs.nixlore.dev>
References: <70925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70925/commits/472380979d8d8663ad65ecb339c4f4e993958c5d
X-GitHub-Login: marenz2569
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rcfile/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/rcfile/default.nix b/pkgs/development/python-modules/rcfile/default.nix
index 0435628023e5..c2360cbc20f7 100644
--- a/pkgs/development/python-modules/rcfile/default.nix
+++ b/pkgs/development/python-modules/rcfile/default.nix
@@ -6,14 +6,12 @@ buildPythonPackage rec {
   pname = "rcfile";
   version = "0.1.4";
 
-  disabled = pythonOlder "2.6" || (isPy3k && pythonOlder "3.3");
-
   src = fetchPypi {
     inherit pname version;
     sha256 = "1ycbbzx3lshdjjin1lnypknhk7iy2vhr1z7g31y2g9l23dzapg91";
   };
 
-  checkInputs = [ nose ];
+  doCheck = false;
 
   meta = with stdenv.lib; {
     description = "Configuration file loader for Python projects";
