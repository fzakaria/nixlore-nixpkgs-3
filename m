From: "Benjamin Staffin" <ben@folsomlabs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] New package: cli53 (AWS Route53 admin CLI tool)
Date: Sun, 24 May 2015 01:40:12 +0000
Message-ID: <7966.patch.a9b9856c37db@nixpkgs.nixlore.dev>
In-Reply-To: <7966@nixpkgs.nixlore.dev>
References: <7966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7966/commits/a9b9856c37db7212fcc8af410f49054abcff7814
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/cli53/default.nix | 25 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix    |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/tools/admin/cli53/default.nix

diff --git a/pkgs/tools/admin/cli53/default.nix b/pkgs/tools/admin/cli53/default.nix
new file mode 100644
index 000000000000..2fa54796e4c4
--- /dev/null
+++ b/pkgs/tools/admin/cli53/default.nix
@@ -0,0 +1,25 @@
+{ lib, buildPythonPackage, pythonPackages, fetchurl }:
+
+buildPythonPackage rec {
+  name = "cli53-${version}";
+  namePrefix = "";  # Suppress "python27-" name prefix
+  version = "0.4.4";
+
+  src = fetchurl {
+    url = "https://pypi.python.org/packages/source/c/cli53/${name}.tar.gz";
+    sha256 = "0s9jzigq6a16m2c3qklssx2lz16cf13g5zh80vh24kxazaxqzbig";
+  };
+
+  propagatedBuildInputs = with pythonPackages; [
+    argparse
+    boto
+    dns
+  ];
+
+  meta = {
+    description = "CLI tool for the Amazon Route 53 DNS service";
+    homepage = https://github.com/barnybug/cli53;
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ benley ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f55c035c3a94..01c88e44253c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -764,6 +764,8 @@ let
 
   ccnet = callPackage ../tools/networking/ccnet { };
 
+  cli53 = callPackage ../tools/admin/cli53 { };
+
   cloud-init = callPackage ../tools/virtualization/cloud-init { };
 
   consul = goPackages.consul;
