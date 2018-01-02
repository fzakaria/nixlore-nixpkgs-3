From: "Dominic Steinitz" <dominic@steinitz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] An attempt at packaging the python package 'us'
Date: Tue, 02 Jan 2018 16:41:34 +0000
Message-ID: <33334.patch.8bf253d536c4@nixpkgs.nixlore.dev>
In-Reply-To: <33334@nixpkgs.nixlore.dev>
References: <33334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33334/commits/8bf253d536c43479b2b5ff90dae2e8748f958ceb
X-GitHub-Login: idontgetoutmuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/us/default.nix | 30 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  9 +++---
 2 files changed, 35 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/development/python-modules/us/default.nix

diff --git a/pkgs/development/python-modules/us/default.nix b/pkgs/development/python-modules/us/default.nix
new file mode 100644
index 000000000000..4ed4c5c1fdac
--- /dev/null
+++ b/pkgs/development/python-modules/us/default.nix
@@ -0,0 +1,30 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, stdenv
+, jellyfish
+}:
+
+buildPythonPackage rec {
+  pname = "us";
+  version = "1.0.0";
+  name = "${pname}-${version}";
+  doCheck = !stdenv.isDarwin;
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1niglalkp7pinibzbxjdz9mxx9qmwkrh8884dag3kr72cfkrpp09";
+  };
+
+  meta = {
+    description = "A package for easily working with US and state metadata";
+    longDescription = ''
+    all US states and territories, postal abbreviations, Associated Press style
+    abbreviations, FIPS codes, capitals, years of statehood, time zones, phonetic
+    state name lookup, is contiguous or continental, URLs to shapefiles for state,
+    census, congressional districts, counties, and census tracts
+    '';
+    homepage = https://github.com/unitedstates/python-us/;
+    license = lib.licenses.bsd3;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e723518b12af..e7d8c8fa4b3f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9794,20 +9794,19 @@ in {
   jabberbot = callPackage ../development/python-modules/jabberbot {};
 
   jedi = callPackage ../development/python-modules/jedi { };
-
   jellyfish = buildPythonPackage rec {
-    version = "0.5.2";
+    version = "0.5.6";
     name = "jellyfish-${version}";
 
     src = pkgs.fetchurl {
       url = "mirror://pypi/j/jellyfish/${name}.tar.gz";
-      sha256 = "15xk0kbr1gig9r1mp22lk9mk3jyi886h8ywn9diixhnyl4q6dacn";
+      sha256 = "1j9rplb16ba2prjj6mip46z0w9pnhnqpwgiwi0x93vnas14rlyl8";
     };
 
     buildInputs = with self; [ pytest unicodecsv ];
 
     meta = {
-      homepage = https://github.com/sunlightlabs/jellyfish;
+      homepage = https://github.com/jamesturk/jellyfish;
       description = "Approximate and phonetic matching of strings";
       maintainers = with maintainers; [ koral ];
     };
@@ -23237,6 +23236,8 @@ EOF
 
   ephem = callPackage ../development/python-modules/ephem { };
 
+  us = callPackage ../development/python-modules/us { };
+
   voluptuous = callPackage ../development/python-modules/voluptuous { };
 });
 
