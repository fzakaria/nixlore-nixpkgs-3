From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] python3Packages.pulumi-gcp: init at 2.12.0
Date: Sat, 04 Apr 2020 15:37:52 +0000
Message-ID: <84258.patch.3d203fab814a@nixpkgs.nixlore.dev>
In-Reply-To: <84258@nixpkgs.nixlore.dev>
References: <84258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84258/commits/3d203fab814a09f8050a1c48f334fd62410a421c
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pulumi-gcp/default.nix     | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  1 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/pulumi-gcp/default.nix

diff --git a/pkgs/development/python-modules/pulumi-gcp/default.nix b/pkgs/development/python-modules/pulumi-gcp/default.nix
new file mode 100644
index 000000000000..bbc55661b781
--- /dev/null
+++ b/pkgs/development/python-modules/pulumi-gcp/default.nix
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
+  pname = "pulumi-gcp";
+  version = "2.12.0";
+  disabled = isPy27;
+
+  src = fetchFromGitHub {
+    owner = "pulumi";
+    repo = "pulumi-gcp";
+    rev = "v${version}";
+    sha256 = "044s01zjjdia6x4ah51y0ln9nb9sl7g1zqcqakwxdfhr159dspb9";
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
+    description = "Pulumi python google cloud platform provider";
+    homepage = "https://github.com/pulumi/pulumi-gcp";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ costrouc ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 93dd89a8651e..b4fb96709baf 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1066,6 +1066,7 @@ in {
 
   pulumi-digitalocean = callPackage ../development/python-modules/pulumi-digitalocean { };
 
+  pulumi-gcp = callPackage ../development/python-modules/pulumi-gcp { };
   backcall = callPackage ../development/python-modules/backcall { };
 
   backoff = callPackage ../development/python-modules/backoff { };
