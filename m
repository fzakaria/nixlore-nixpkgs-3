From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] python3Packages.pulumi-aws: init at 1.29.0
Date: Sat, 04 Apr 2020 15:37:49 +0000
Message-ID: <84258.patch.51bb96e7c027@nixpkgs.nixlore.dev>
In-Reply-To: <84258@nixpkgs.nixlore.dev>
References: <84258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84258/commits/51bb96e7c027915452dc9fce42ccb398917ba8c2
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pulumi-aws/default.nix     | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  1 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/pulumi-aws/default.nix

diff --git a/pkgs/development/python-modules/pulumi-aws/default.nix b/pkgs/development/python-modules/pulumi-aws/default.nix
new file mode 100644
index 000000000000..618f23a40c3f
--- /dev/null
+++ b/pkgs/development/python-modules/pulumi-aws/default.nix
@@ -0,0 +1,46 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pulumi
+, parver
+, semver
+, isPy27
+}:
+
+buildPythonPackage rec {
+  pname = "pulumi-aws";
+  version = "1.29.0";
+  disabled = isPy27;
+
+  src = fetchFromGitHub {
+    owner = "pulumi";
+    repo = "pulumi-aws";
+    rev = "v${version}";
+    sha256 = "0qmaz3fqnwh6yrw3rr0hr5nkh9a0das37a40gybsxnzkdlg66zvi";
+  };
+
+  propagatedBuildInputs = [
+    pulumi
+    parver
+    semver
+  ];
+
+  preBuild = ''
+    cd sdk/python
+
+    substituteInPlace setup.py \
+      --replace "$" "" \
+      --replace "{VERSION}" "${version}" \
+      --replace "{PLUGIN_VERSION}" "v${version}"
+  '';
+
+  # checks require cloud resources
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Pulumi python amazon web services provider";
+    homepage = "https://github.com/pulumi/pulumi-aws";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ costrouc ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ed13abb48f07..c9ac56732264 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1060,6 +1060,7 @@ in {
 
   pulumi = callPackage ../development/python-modules/pulumi { };
 
+  pulumi-aws = callPackage ../development/python-modules/pulumi-aws { };
   backcall = callPackage ../development/python-modules/backcall { };
 
   backoff = callPackage ../development/python-modules/backoff { };
