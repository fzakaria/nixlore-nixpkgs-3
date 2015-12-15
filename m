From: "Antoine Eiche" <lewo@abesis.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] devpi-client: init at 2.3.2
Date: Tue, 15 Dec 2015 20:58:09 +0000
Message-ID: <11753.patch.f21a65f71962@nixpkgs.nixlore.dev>
In-Reply-To: <11753@nixpkgs.nixlore.dev>
References: <11753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11753/commits/f21a65f719627161acc22407e9ec838893af60a9
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/devpi-client/default.nix            | 20 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/development/tools/devpi-client/default.nix

diff --git a/pkgs/development/tools/devpi-client/default.nix b/pkgs/development/tools/devpi-client/default.nix
new file mode 100644
index 000000000000..5db62da06d85
--- /dev/null
+++ b/pkgs/development/tools/devpi-client/default.nix
@@ -0,0 +1,20 @@
+{ stdenv, fetchurl, pythonPackages, python} :
+
+pythonPackages.buildPythonPackage rec {
+  name = "devpi-client-${version}";
+  version = "2.3.2";
+
+  src = fetchurl {
+    url = "https://pypi.python.org/packages/source/d/devpi-client/devpi-client-${version}.tar.gz";
+    md5= "bfc8cd768f983fd0585c347bca00c8bb";
+  };
+
+  buildInputs = [ pythonPackages.tox pythonPackages.check-manifest pythonPackages.devpi-common pythonPackages.pkginfo ];
+  meta = {
+    homepage = http://doc.devpi.net;
+    description = "Github-style pypi index server and packaging meta tool";
+    license = stdenv.lib.licenses.mit;
+    maintainers = [stdenv.lib.maintainers.lewo];
+
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index efc59b70340f..44a4bf275555 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3835,6 +3835,8 @@ let
   cython = pythonPackages.cython;
   cython3 = python3Packages.cython;
 
+  devpi-client = callPackage ../development/tools/devpi-client {};
+
   ecl = callPackage ../development/compilers/ecl { };
 
   eql = callPackage ../development/compilers/eql {};
