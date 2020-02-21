From: "Paul Myjavec" <pauly@myjavec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aws-mfa: init at v0.0.12
Date: Fri, 21 Feb 2020 03:49:44 +0000
Message-ID: <80686.patch.1657fed0c8cf@nixpkgs.nixlore.dev>
In-Reply-To: <80686@nixpkgs.nixlore.dev>
References: <80686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80686/commits/1657fed0c8cf021d9120d705f719ec05332f1689
X-GitHub-Login: pmyjavec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/aws-mfa/default.nix | 22 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/tools/security/aws-mfa/default.nix

diff --git a/pkgs/tools/security/aws-mfa/default.nix b/pkgs/tools/security/aws-mfa/default.nix
new file mode 100644
index 000000000000..41134c9645e4
--- /dev/null
+++ b/pkgs/tools/security/aws-mfa/default.nix
@@ -0,0 +1,22 @@
+{ lib, python3Packages }:
+
+python3Packages.buildPythonApplication rec {
+  pname = "aws-mfa";
+  version = "0.0.12";
+  format = "wheel";
+
+  src = python3Packages.fetchPypi {
+    inherit version format;
+    pname  = "aws_mfa";
+    sha256 = "aef772e38734f1a50e618a2b19a8a69e5f0ced9cbeaf3be5132e9e1ba04fa294";
+  };
+
+  propagatedBuildInputs = with python3Packages; [ boto3 ];
+
+  meta = with lib; {
+    description = "Easily manage your AWS Security Credentials when using Multi-Factor Authentication";
+    homepage = "https://github.com/broamski/aws-mfa";
+    license = licenses.mit;
+    maintainers = maintainers.pmyjavec;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d681fd0fe039..a4e0cc9fbd91 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -726,6 +726,8 @@ in
 
   aws-google-auth = python3Packages.callPackage ../tools/admin/aws-google-auth { };
 
+  aws-mfa = callPackage ../tools/security/aws-mfa {};
+
   aws-okta = callPackage ../tools/security/aws-okta { };
 
   aws-rotate-key = callPackage ../tools/admin/aws-rotate-key { };
