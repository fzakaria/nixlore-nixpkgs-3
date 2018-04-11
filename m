From: =?utf-8?q?Maxime_D=C3=A9n=C3=A8s?= <mail@maximedenes.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.macpack: init at 1.0.3
Date: Wed, 11 Apr 2018 20:17:08 +0000
Message-ID: <38807.patch.edc64d6246e4@nixpkgs.nixlore.dev>
In-Reply-To: <38807@nixpkgs.nixlore.dev>
References: <38807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38807/commits/edc64d6246e412de1c75cd2bf625469f0ffb2700
X-GitHub-Login: maximedenes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/macpack/default.nix        | 19 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/development/python-modules/macpack/default.nix

diff --git a/pkgs/development/python-modules/macpack/default.nix b/pkgs/development/python-modules/macpack/default.nix
new file mode 100644
index 000000000000..90fec9411f8e
--- /dev/null
+++ b/pkgs/development/python-modules/macpack/default.nix
@@ -0,0 +1,19 @@
+{ stdenv, buildPythonPackage, fetchPypi, isPy3k }:
+
+buildPythonPackage rec {
+  pname = "macpack";
+  version = "1.0.3";
+  disabled = !isPy3k;
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0xa1ybrkjkbymjw0wrk9x2w03jck5z3330f5ns1g29hlv5yr7h83";
+  };
+
+  meta = {
+    description = "A utility that makes a macOS binary redistributable";
+    license = stdenv.lib.licenses.mit;
+    homepage = https://github.com/chearon/macpack;
+  };
+
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d7657ffc359d..56f7b398a683 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3529,6 +3529,8 @@ in {
 
   m2r = callPackage ../development/python-modules/m2r { };
 
+  macpack = callPackage ../development/python-modules/macpack { };
+
   mailchimp = buildPythonPackage rec {
     version = "2.0.9";
     name = "mailchimp-${version}";
