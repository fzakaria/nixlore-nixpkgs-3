From: "Marcus Boyd" <mwb@geosol.com.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] pls still not passing tests
Date: Fri, 14 Feb 2020 03:17:18 +0000
Message-ID: <80084.patch.1bd49f9d5f85@nixpkgs.nixlore.dev>
In-Reply-To: <80084@nixpkgs.nixlore.dev>
References: <80084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80084/commits/1bd49f9d5f85b4c62b8737d94745fe4a063305b2
X-GitHub-Login: marcus7070
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jedi/default.nix       | 10 +++++-----
 .../python-modules/python-language-server/default.nix  |  4 ++++
 2 files changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/jedi/default.nix b/pkgs/development/python-modules/jedi/default.nix
index eb3cdfaadd87..0c7f84898bfb 100644
--- a/pkgs/development/python-modules/jedi/default.nix
+++ b/pkgs/development/python-modules/jedi/default.nix
@@ -2,16 +2,16 @@
 
 buildPythonPackage rec {
   pname = "jedi";
-  version = "0.15.2";
+  version = "0.16.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "e909527104a903606dd63bea6e8e888833f0ef087057829b89a18364a856f807";
+    sha256 = "1mb5kmrk9bkc3kwzx02j62cdan1jqd92q1z7h7wi9d30jg5p3j6m";
   };
 
-  postPatch = ''
-    substituteInPlace requirements.txt --replace "parso==0.1.0" "parso"
-  '';
+  # postPatch = ''
+  #   substituteInPlace requirements.txt --replace "parso==0.1.0" "parso"
+  # '';
 
   checkInputs = [ pytest glibcLocales tox pytestcov ];
 
diff --git a/pkgs/development/python-modules/python-language-server/default.nix b/pkgs/development/python-modules/python-language-server/default.nix
index c59b55069a1a..f4da53bc6bca 100644
--- a/pkgs/development/python-modules/python-language-server/default.nix
+++ b/pkgs/development/python-modules/python-language-server/default.nix
@@ -30,6 +30,10 @@ buildPythonPackage rec {
     sha256 = "1h0w7x7d9g3z7vmxn5w7qxdkjya3sl0xfnklfaaaj8dkb5mjldpi";
   };
 
+  postPatch = ''
+    substituteInPlace setup.py --replace "jedi>=0.14.1,<0.16" "jedi>=0.14.1"
+  '';
+
   # The tests require all the providers, disable otherwise.
   doCheck = providers == ["*"];
 
