From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] python3Packages.pulumi: init at 1.14.0
Date: Sat, 04 Apr 2020 15:37:48 +0000
Message-ID: <84258.patch.c40b68bf136f@nixpkgs.nixlore.dev>
In-Reply-To: <84258@nixpkgs.nixlore.dev>
References: <84258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84258/commits/c40b68bf136ffbe3319a2d0548387707492bf39c
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pulumi/default.nix         | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/pulumi/default.nix

diff --git a/pkgs/development/python-modules/pulumi/default.nix b/pkgs/development/python-modules/pulumi/default.nix
new file mode 100644
index 000000000000..1296bc4ca199
--- /dev/null
+++ b/pkgs/development/python-modules/pulumi/default.nix
@@ -0,0 +1,52 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, protobuf
+, dill
+, grpcio
+, pulumi-bin
+, isPy27
+}:
+
+buildPythonPackage rec {
+  pname = "pulumi";
+  version = "1.14.0";
+  disabled = isPy27;
+
+  src = fetchFromGitHub {
+    owner = "pulumi";
+    repo = "pulumi";
+    rev = "v${version}";
+    sha256 = "1qx485dy5ixx83nfar146br021wlgswqp7ia8lpi5nk880v3izs7";
+  };
+
+  propagatedBuildInputs = [
+    protobuf
+    dill
+    grpcio
+  ];
+
+  checkInputs = [
+    pulumi-bin
+  ];
+
+  postConfigure = ''
+    cp README.md sdk/python/lib
+    cd sdk/python/lib
+
+    substituteInPlace setup.py \
+      --replace "$" "" \
+      --replace "{VERSION}" "${version}"
+  '';
+
+  checkPhase = ''
+    python -m unittest discover -s test
+  '';
+
+  meta = with lib; {
+    description = "Modern Infrastructure as Code. Any cloud, any language";
+    homepage = "https://github.com/pulumi/pulumi";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ costrouc ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9cd3243d1a98..ed13abb48f07 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1058,6 +1058,8 @@ in {
 
   babelgladeextractor = callPackage ../development/python-modules/babelgladeextractor { };
 
+  pulumi = callPackage ../development/python-modules/pulumi { };
+
   backcall = callPackage ../development/python-modules/backcall { };
 
   backoff = callPackage ../development/python-modules/backoff { };
