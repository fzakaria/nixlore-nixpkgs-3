From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] python3Packages.pulumi-kubernetes: init at 1.6.0
Date: Sat, 04 Apr 2020 15:37:53 +0000
Message-ID: <84258.patch.d2f4d74df0f2@nixpkgs.nixlore.dev>
In-Reply-To: <84258@nixpkgs.nixlore.dev>
References: <84258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84258/commits/d2f4d74df0f2448de518efee933a5a9cf7e037a5
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pulumi-kubernetes/default.nix             | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/pulumi-kubernetes/default.nix

diff --git a/pkgs/development/python-modules/pulumi-kubernetes/default.nix b/pkgs/development/python-modules/pulumi-kubernetes/default.nix
new file mode 100644
index 000000000000..57498037e347
--- /dev/null
+++ b/pkgs/development/python-modules/pulumi-kubernetes/default.nix
@@ -0,0 +1,50 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pulumi
+, parver
+, semver
+, requests
+, isPy27
+}:
+
+buildPythonPackage rec {
+  pname = "pulumi-kubernetes";
+  version = "1.6.0";
+  disabled = isPy27;
+
+  src = fetchFromGitHub {
+    owner = "pulumi";
+    repo = "pulumi-kubernetes";
+    rev = "v${version}";
+    sha256 = "19q5xp6rjxg3j5xli8rd5v4jjm88bnbf837g3mgz538w1df0859v";
+  };
+
+  propagatedBuildInputs = [
+    pulumi
+    parver
+    semver
+    requests
+  ];
+
+  preBuild = ''
+    cp README.md sdk/python/
+    cd sdk/python
+
+    substituteInPlace setup.py \
+      --replace "$" "" \
+      --replace "{VERSION}" "${version}" \
+      --replace "{PLUGIN_VERSION}" "v${version}" \
+      --replace "requests>=2.21.0,<2.22.0" "requests"
+  '';
+
+  # checks require cloud resources
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Pulumi python kubernetes provider";
+    homepage = "https://github.com/pulumi/pulumi-kubernetes";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ costrouc ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b4fb96709baf..287d92163a4b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1067,6 +1067,8 @@ in {
   pulumi-digitalocean = callPackage ../development/python-modules/pulumi-digitalocean { };
 
   pulumi-gcp = callPackage ../development/python-modules/pulumi-gcp { };
+
+  pulumi-kubernetes = callPackage ../development/python-modules/pulumi-kubernetes { };
   backcall = callPackage ../development/python-modules/backcall { };
 
   backoff = callPackage ../development/python-modules/backoff { };
