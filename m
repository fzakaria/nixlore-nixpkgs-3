From: "Taito Horiuchi" <taito.horiuchi@relexsolutions.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.robotframework-debuglibrary: init at 1.2
Date: Fri, 14 Feb 2020 19:06:52 +0000
Message-ID: <80134.patch.5ed5bb75ac4b@nixpkgs.nixlore.dev>
In-Reply-To: <80134@nixpkgs.nixlore.dev>
References: <80134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80134/commits/5ed5bb75ac4b3702cb3f3dc6f56157f3107e74b4
X-GitHub-Login: talkara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../robotframework-debuglibrary/default.nix   | 28 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  8 ++++--
 2 files changed, 33 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/development/python-modules/robotframework-debuglibrary/default.nix

diff --git a/pkgs/development/python-modules/robotframework-debuglibrary/default.nix b/pkgs/development/python-modules/robotframework-debuglibrary/default.nix
new file mode 100644
index 000000000000..af0f2e6eca26
--- /dev/null
+++ b/pkgs/development/python-modules/robotframework-debuglibrary/default.nix
@@ -0,0 +1,28 @@
+{ stdenv
+, buildPythonPackage
+, fetchPypi
+, prompt_toolkit
+, pygments
+, robotframework
+}:
+buildPythonPackage rec {
+  version = "1.2";
+  pname = "robotframework-debuglibrary";
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "a464f1241d8ea113468119936789ffaf6b49714769fd5f3dde236de2ddee208c";
+  };
+  # unit tests are impure
+  doCheck = false;
+  propagatedBuildInputs = [
+    prompt_toolkit
+    pygments
+    robotframework
+  ];
+  meta = with stdenv.lib; {
+    description = "Robotframework-DebugLibrary is a debug library for RobotFramework";
+    homepage = https://github.com/xyb/robotframework-debuglibrary/;
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ talkara ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 02c6ef3cd265..843d44c602df 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1487,7 +1487,7 @@ in {
   webapp2 = callPackage ../development/python-modules/webapp2 { };
 
   wordcloud = callPackage ../development/python-modules/wordcloud { };
-  
+
   wrf-python = callPackage ../development/python-modules/wrf-python { };
 
   pyunbound = callPackage ../tools/networking/unbound/python.nix { };
@@ -1681,7 +1681,7 @@ in {
 
   asn1ate = callPackage ../development/python-modules/asn1ate { };
 
-  atlassian-python-api = callPackage ../development/python-modules/atlassian-python-api { };  
+  atlassian-python-api = callPackage ../development/python-modules/atlassian-python-api { };
 
   atomiclong = callPackage ../development/python-modules/atomiclong { };
 
@@ -4375,7 +4375,7 @@ in {
 
   nbconvert = callPackage ../development/python-modules/nbconvert { };
 
-  nbformat = if isPy3k then 
+  nbformat = if isPy3k then
     callPackage ../development/python-modules/nbformat { }
   else callPackage ../development/python-modules/nbformat/2.nix { };
 
@@ -5343,6 +5343,8 @@ in {
 
   robotframework-databaselibrary = callPackage ../development/python-modules/robotframework-databaselibrary { };
 
+  robotframework-debuglibrary = callPackage ../development/python-modules/robotframework-debuglibrary { };
+
   robotframework-requests = callPackage ../development/python-modules/robotframework-requests { };
 
   robotframework-ride = callPackage ../development/python-modules/robotframework-ride { };
