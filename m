From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pythonPackges.pyrax: enable tests
Date: Wed, 08 Mar 2017 19:31:38 +0000
Message-ID: <23649.patch.d639498ed9da@nixpkgs.nixlore.dev>
In-Reply-To: <23649@nixpkgs.nixlore.dev>
References: <23649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23649/commits/d639498ed9da1001663b86efc14e1c751f384863
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyrax.nix | 9 ++++++++-
 pkgs/top-level/python-packages.nix        | 4 +++-
 2 files changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyrax.nix b/pkgs/development/python-modules/pyrax.nix
index b0fc29d3cc94..0abf54f03fe1 100644
--- a/pkgs/development/python-modules/pyrax.nix
+++ b/pkgs/development/python-modules/pyrax.nix
@@ -1,5 +1,5 @@
 { lib, buildPythonPackage, fetchurl, requests2, novaclient, keyring,
-  rackspace-novaclient, six, isPy3k }:
+  rackspace-novaclient, six, isPy3k, pytest, glibcLocales }:
 buildPythonPackage rec {
   name = "pyrax-1.9.8";
 
@@ -17,6 +17,13 @@ buildPythonPackage rec {
   disabled = isPy3k;
   propagatedBuildInputs = [ requests2 novaclient keyring rackspace-novaclient six ];
 
+  LC_ALL = "en_US.UTF-8";
+  buildInputs = [ pytest glibcLocales ];
+
+  checkPhase = ''
+    py.test tests/unit
+  '';
+
   meta = {
     homepage = "https://github.com/rackspace/pyrax";
     license = lib.licenses.asl20;
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5559b0547a0e..49f5a48476ec 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -21556,7 +21556,9 @@ in {
 
   rackspace-novaclient = callPackage ../development/python-modules/rackspace-novaclient.nix { };
 
-  pyrax = callPackage ../development/python-modules/pyrax.nix { };
+  pyrax = callPackage ../development/python-modules/pyrax.nix {
+    glibcLocales = pkgs.glibcLocales;
+  };
 
   pyreport = buildPythonPackage (rec {
     name = "pyreport-0.3.4c";
