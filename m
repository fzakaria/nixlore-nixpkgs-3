From: "Zhenya Vinogradov" <zhenyavinogradov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.pyln-client: init at 0.8.0
Date: Tue, 05 May 2020 05:32:34 +0000
Message-ID: <86882.patch.1b5e2de86a34@nixpkgs.nixlore.dev>
In-Reply-To: <86882@nixpkgs.nixlore.dev>
References: <86882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86882/commits/1b5e2de86a34d407c6686c386e9827020a3bc165
X-GitHub-Login: zhenyavinogradov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyln-client/default.nix    | 25 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyln-client/default.nix

diff --git a/pkgs/development/python-modules/pyln-client/default.nix b/pkgs/development/python-modules/pyln-client/default.nix
new file mode 100644
index 000000000000..cf3c1303e521
--- /dev/null
+++ b/pkgs/development/python-modules/pyln-client/default.nix
@@ -0,0 +1,25 @@
+{ lib, buildPythonPackage, isPy27, fetchPypi }:
+
+buildPythonPackage rec {
+  pname = "pyln-client";
+  version = "0.8.0";
+
+  disabled = isPy27;
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "16l8d9fy8nq5b66nmw8l31z9js4l0mxiw9mcrg3k8myd9p34l9l3";
+  };
+
+  # the distribution lacks requirements.txt file, it should be empty
+  postPatch = ''
+    touch requirements.txt
+  '';
+
+  meta = with lib; {
+    description = "Client library for lightningd";
+    homepage = https://github.com/ElementsProject/lightning;
+    license = licenses.mit;
+    maintainers = with maintainers; [ zhenyavinogradov ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5548f8c75a7d..743cb2162dd1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7328,6 +7328,8 @@ in {
 
   rxv     = callPackage ../development/python-modules/rxv     { };
 
+  pyln-client = callPackage ../development/python-modules/pyln-client { };
+
 });
 
 in fix' (extends overrides packages)
