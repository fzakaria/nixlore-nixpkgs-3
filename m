From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pythonPackages.pytest-localserver: Change to use python packaging tools
Date: Tue, 30 May 2017 13:41:33 +0000
Message-ID: <26238.patch.9f5760af4a7a@nixpkgs.nixlore.dev>
In-Reply-To: <26238@nixpkgs.nixlore.dev>
References: <26238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26238/commits/9f5760af4a7a71e606a2ed98ae45b808e0e86755
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9fcbe02c07f0..e6299d7bae15 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5280,11 +5280,12 @@ in {
   pytest_xdist = callPackage ../development/python-modules/pytest-xdist { };
 
   pytest-localserver = buildPythonPackage rec {
-    name = "pytest-localserver-${version}";
+    pname = "pytest-localserver";
+    name = "${pname}-${version}";
     version = "0.3.7";
 
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/p/pytest-localserver/${name}.tar.gz";
+    src = fetchPypi {
+      inherit pname version;
       sha256 = "1c11hn61n06ms0wmw6536vs5k4k9hlndxsb3p170nva56a9dfa6q";
     };
 
