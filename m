From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] python3Packages.pulumi-random: init at 1.6.0
Date: Sat, 04 Apr 2020 15:37:54 +0000
Message-ID: <84258.patch.79c115d45c50@nixpkgs.nixlore.dev>
In-Reply-To: <84258@nixpkgs.nixlore.dev>
References: <84258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84258/commits/79c115d45c506fb8fcb10d0ab3bebf86c9110f09
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pulumi-random/default.nix  | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  3 ++
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/pulumi-random/default.nix

diff --git a/pkgs/development/python-modules/pulumi-random/default.nix b/pkgs/development/python-modules/pulumi-random/default.nix
new file mode 100644
index 000000000000..64298919e2ff
--- /dev/null
+++ b/pkgs/development/python-modules/pulumi-random/default.nix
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
+  pname = "pulumi-random";
+  version = "1.6.0";
+  disabled = isPy27;
+
+  src = fetchFromGitHub {
+    owner = "pulumi";
+    repo = "pulumi-random";
+    rev = "v${version}";
+    sha256 = "18wyq7c0gi137j2bpjnbf6rwqflh6q4sp9xfmbd1dc31mbr834wf";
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
+    description = "Pulumi python random provider";
+    homepage = "https://github.com/pulumi/pulumi-random";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ costrouc ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 287d92163a4b..b6ea3bfa567c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1069,6 +1069,9 @@ in {
   pulumi-gcp = callPackage ../development/python-modules/pulumi-gcp { };
 
   pulumi-kubernetes = callPackage ../development/python-modules/pulumi-kubernetes { };
+
+  pulumi-random = callPackage ../development/python-modules/pulumi-random { };
+
   backcall = callPackage ../development/python-modules/backcall { };
 
   backoff = callPackage ../development/python-modules/backoff { };
