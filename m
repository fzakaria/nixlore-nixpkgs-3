From: "muflax" <mail@muflax.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] awscli: update to 1.6.10 and adopt it
Date: Fri, 26 Dec 2014 05:18:14 +0000
Message-ID: <5473.patch.1b8192aec636@nixpkgs.nixlore.dev>
In-Reply-To: <5473@nixpkgs.nixlore.dev>
References: <5473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5473/commits/1b8192aec636401c05ef79c8f5e65e5a8f42aac4
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/awscli/default.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/admin/awscli/default.nix b/pkgs/tools/admin/awscli/default.nix
index 9b9ae350d2c9..6421b22c6d73 100644
--- a/pkgs/tools/admin/awscli/default.nix
+++ b/pkgs/tools/admin/awscli/default.nix
@@ -2,15 +2,15 @@
 
 pythonPackages.buildPythonPackage rec {
   name = "awscli-${version}";
-  version = "1.5.5";
+  version = "1.6.10";
   namePrefix = "";
 
   src = fetchurl {
     url = "https://github.com/aws/aws-cli/archive/${version}.tar.gz";
-    sha256 = "1xqaav4g07jzv8i4hkf52dimgmc0zv0fj9rbvz5kiln8470qzifw";
+    sha256 = "1g25yqxpcjrwjiibwgjrlqdyx6hpdlcb6zr2s05w592gr9gpbwpm";
   };
 
-  propagatedBuildInputs = [ 
+  propagatedBuildInputs = [
     pythonPackages.botocore
     pythonPackages.bcdoc
     pythonPackages.six
@@ -19,4 +19,11 @@ pythonPackages.buildPythonPackage rec {
     pythonPackages.rsa
     pythonPackages.pyasn1
   ];
+
+  meta = {
+    homepage = https://aws.amazon.com/cli/;
+    description = "unified tool to manage your AWS services";
+    license = stdenv.lib.licenses.asl20;
+    maintainers = with stdenv.lib.maintainers; [ muflax ];
+  };
 }
