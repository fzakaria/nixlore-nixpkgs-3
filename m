From: "Andrew Childs" <lorne@cons.org.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ec2-instance-connect-cli: init at 1.0.0
Date: Sun, 11 Aug 2019 07:38:19 +0000
Message-ID: <66466.patch.27ced7ddbd72@nixpkgs.nixlore.dev>
In-Reply-To: <66466@nixpkgs.nixlore.dev>
References: <66466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66466/commits/27ced7ddbd72782ffb2f9dfd588b1ecaf7c354fb
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ec2-instance-connect-cli/default.nix      | 25 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/tools/security/ec2-instance-connect-cli/default.nix

diff --git a/pkgs/tools/security/ec2-instance-connect-cli/default.nix b/pkgs/tools/security/ec2-instance-connect-cli/default.nix
new file mode 100644
index 000000000000..1586d062bce5
--- /dev/null
+++ b/pkgs/tools/security/ec2-instance-connect-cli/default.nix
@@ -0,0 +1,25 @@
+{ buildPythonPackage, fetchPypi, lib, botocore }:
+
+buildPythonPackage rec {
+  pname = "ec2-instance-connect-cli";
+  version = "1.0.0";
+
+  src = fetchPypi {
+    pname = "ec2instanceconnectcli";
+    inherit version;
+    sha256 = "1s4xya5ddlv9vbbn62lhcspl4g1fjqhh5nq2snbmliqssmw8r0fw";
+  };
+
+  propagatedBuildInputs = [ botocore ];
+
+  postInstall = ''
+    rm -v $out/bin/*.cmd
+  '';
+
+  meta = {
+    homepage = https://aws.amazon.com/cli/;
+    description = "An all-in-one client for EC2 Instance Connect that handles key brokerage and establishing connection to EC2 Instances";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ thefloweringash ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d4a60b3af852..09305c3ccf0e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -808,6 +808,8 @@ in
 
   dpt-rp1-py = callPackage ../tools/misc/dpt-rp1-py { };
 
+  ec2-instance-connect-cli = python3Packages.callPackage ../tools/security/ec2-instance-connect-cli { };
+
   ecdsautils = callPackage ../tools/security/ecdsautils { };
 
   sedutil = callPackage ../tools/security/sedutil { };
