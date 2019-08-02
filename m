From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.nbval: 0.9.1 -> 0.9.2
Date: Fri, 02 Aug 2019 23:19:14 +0000
Message-ID: <65823.patch.ca814a8a228e@nixpkgs.nixlore.dev>
In-Reply-To: <65823@nixpkgs.nixlore.dev>
References: <65823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65823/commits/ca814a8a228ec9a71c0ab2b41cb4334e484f6731
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nbval/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/nbval/default.nix b/pkgs/development/python-modules/nbval/default.nix
index c9ab72894efe..a0e6982f5e40 100644
--- a/pkgs/development/python-modules/nbval/default.nix
+++ b/pkgs/development/python-modules/nbval/default.nix
@@ -15,19 +15,20 @@
 
 buildPythonPackage rec {
   pname = "nbval";
-  version = "0.9.1";
+  version = "0.9.2";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "3f18b87af4e94ccd073263dd58cd3eebabe9f5e4d6ab535b39d3af64811c7eda";
+    sha256 = "0g8xl4158ngyhiynrkk72jpawnk4isznbijz0w085g269fps0vp2";
   };
 
   LC_ALL = "en_US.UTF-8";
 
   buildInputs = [ glibcLocales ];
-  checkInputs = [ matplotlib sympy pytestcov ];
+  checkInputs = [ matplotlib sympy pytestcov pytest ];
   propagatedBuildInputs = [ coverage ipykernel jupyter_client nbformat pytest six ];
 
+  # ignore impure tests
   checkPhase = ''
     pytest tests --current-env --ignore tests/test_timeouts.py
   '';
