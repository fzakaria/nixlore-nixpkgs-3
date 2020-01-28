From: "Mohammed Kamal" <xfoxawy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] address reviewers comments
Date: Tue, 28 Jan 2020 01:00:53 +0000
Message-ID: <78649.patch.4d359455d0f4@nixpkgs.nixlore.dev>
In-Reply-To: <78649@nixpkgs.nixlore.dev>
References: <78649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78649/commits/4d359455d0f4fa5bba8993bfaccea59bb97a3f67
X-GitHub-Login: xfoxawy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                      | 1 +
 pkgs/development/python-modules/sendgrid/default.nix | 6 ++++--
 pkgs/top-level/python-packages.nix                   | 4 ++--
 3 files changed, 7 insertions(+), 4 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b12df2169caa..ead595b0a3b4 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7525,6 +7525,7 @@
   xfoxawy = {
     email = "xfoxawy@gmail.com";
     github = "xfoxawy";
+    githubId = 5111856;
     name = "Mohammed Kamal";
   }
   y0no = {
diff --git a/pkgs/development/python-modules/sendgrid/default.nix b/pkgs/development/python-modules/sendgrid/default.nix
index b378b27d0307..9cc87380ba07 100644
--- a/pkgs/development/python-modules/sendgrid/default.nix
+++ b/pkgs/development/python-modules/sendgrid/default.nix
@@ -21,13 +21,15 @@ buildPythonPackage rec {
     sha256 = "5ad98598c13b8cf5545d20f6fb6ecf967a08b48e3e175affabd82cfc71522d01";
   };
 
-  doCheck = false; # fails due to missing file sendgrid/helpers/inbound/config.yml, https://github.com/sendgrid/sendgrid-python/issues/868
+ checkPhase = ''
+  test --ignore=tests/test_app.py
+ '';
  
  propagatedBuildInputs = [ flask pyyaml six pytest mock codecov coverage python-http-client];
  
   meta = with lib; {
     description = "Twilio SendGrid library for Python";
-    homepage = https://pypi.org/project/sendgrid/;
+    homepage = "https://github.com/sendgrid/sendgrid-python";
     license = licenses.mit;
     maintainers = with maintainers; [ xfoxawy ];
   };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 70fe06c309bd..a56185810fa6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4918,7 +4918,7 @@ in {
     doCheck = false;
   });
 
-  python-http-client = callPackage ../development/python-modules/python-http-client {};
+  python-http-client = callPackage ../development/python-modules/python-http-client { };
 
   rabbitpy = callPackage ../development/python-modules/rabbitpy { };
 
@@ -6227,7 +6227,7 @@ in {
 
   send2trash = callPackage ../development/python-modules/send2trash { };
 
-  sendgrid = callPackage ../development/python-modules/sendgrid {};
+  sendgrid = callPackage ../development/python-modules/sendgrid { };
 
   sigtools = callPackage ../development/python-modules/sigtools { };
 
