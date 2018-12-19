From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pythonPackages.msrest: init 0.6.2
Date: Wed, 19 Dec 2018 23:18:22 +0000
Message-ID: <52550.patch.0013485d4cfe@nixpkgs.nixlore.dev>
In-Reply-To: <52550@nixpkgs.nixlore.dev>
References: <52550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52550/commits/0013485d4cfebcc43438ad3b8edf6a761500df5c
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/msrest/default.nix         | 28 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/python-modules/msrest/default.nix

diff --git a/pkgs/development/python-modules/msrest/default.nix b/pkgs/development/python-modules/msrest/default.nix
new file mode 100644
index 000000000000..d57eb1cd1a0f
--- /dev/null
+++ b/pkgs/development/python-modules/msrest/default.nix
@@ -0,0 +1,28 @@
+{ pkgs
+, buildPythonPackage
+, fetchPypi
+, python
+, certifi
+, requests_oauthlib
+, typing
+, isodate
+}:
+
+buildPythonPackage rec {
+  version = "0.6.2";
+  pname = "msrest";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0icklfjaagk0j9iwq897avmqhwwmgs7c5yy5jw3ppdqz6h0sm38v";
+  };
+
+  propagatedBuildInputs = [ certifi requests_oauthlib typing isodate ];
+
+  meta = with pkgs.lib; {
+    description = "The runtime library 'msrest' for AutoRest generated Python clients.";
+    homepage = "https://azure.microsoft.com/en-us/develop/python/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ bendlas ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f011fdd1236c..1157c2931c9c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -498,6 +498,8 @@ in {
     mpi = pkgs.openmpi;
   };
 
+  msrest = callPackage ../development/python-modules/msrest { };
+
   multiset = callPackage ../development/python-modules/multiset { };
 
   mwclient = callPackage ../development/python-modules/mwclient { };
