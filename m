From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] python3Packages.pulumi-digitalocean: init at 1.9.0
Date: Sat, 04 Apr 2020 15:37:51 +0000
Message-ID: <84258.patch.d4176284dcd1@nixpkgs.nixlore.dev>
In-Reply-To: <84258@nixpkgs.nixlore.dev>
References: <84258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84258/commits/d4176284dcd12fa53f20b9bd30cdd8002072c562
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pulumi-digitalocean/default.nix           | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  3 ++
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/pulumi-digitalocean/default.nix

diff --git a/pkgs/development/python-modules/pulumi-digitalocean/default.nix b/pkgs/development/python-modules/pulumi-digitalocean/default.nix
new file mode 100644
index 000000000000..df3e521f1cf1
--- /dev/null
+++ b/pkgs/development/python-modules/pulumi-digitalocean/default.nix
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
+  pname = "pulumi-digitalocean";
+  version = "1.9.0";
+  disabled = isPy27;
+
+  src = fetchFromGitHub {
+    owner = "pulumi";
+    repo = "pulumi-digitalocean";
+    rev = "v${version}";
+    sha256 = "1bd0qks159hsva0pl5c28pb3i812h0ib24l2pdfcf5q775m33i70";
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
+    description = "Pulumi python digital ocean provider";
+    homepage = "https://github.com/pulumi/pulumi-digitalocean";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ costrouc ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f282969037b7..93dd89a8651e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1063,6 +1063,9 @@ in {
   pulumi-aws = callPackage ../development/python-modules/pulumi-aws { };
 
   pulumi-azure = callPackage ../development/python-modules/pulumi-azure { };
+
+  pulumi-digitalocean = callPackage ../development/python-modules/pulumi-digitalocean { };
+
   backcall = callPackage ../development/python-modules/backcall { };
 
   backoff = callPackage ../development/python-modules/backoff { };
