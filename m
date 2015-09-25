From: "Florian Paul Schmidt" <mista.tapas@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] applications/networking/morphis: add package 0.8 (fps mirror)
Date: Fri, 25 Sep 2015 10:28:50 +0000
Message-ID: <10053.patch.aa24c5209094@nixpkgs.nixlore.dev>
In-Reply-To: <10053@nixpkgs.nixlore.dev>
References: <10053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10053/commits/aa24c5209094f4f6615f3fe97e8b22059ddc9a8d
X-GitHub-Login: fps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/morphis/default.nix            | 31 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 +++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/applications/networking/morphis/default.nix

diff --git a/pkgs/applications/networking/morphis/default.nix b/pkgs/applications/networking/morphis/default.nix
new file mode 100644
index 000000000000..579837f70237
--- /dev/null
+++ b/pkgs/applications/networking/morphis/default.nix
@@ -0,0 +1,31 @@
+{ lib, fetchFromGitHub, pythonPackages }:
+
+pythonPackages.buildPythonPackage rec {
+  name = "morphis-${version}";
+  version = "0.8";
+  namePrefix = "";
+
+  enableParallelBuilding = true;
+
+  src = fetchFromGitHub {
+    owner = "fps";
+    repo = "morphis-mirror";
+    rev = "135ac9d8101d03c83a90e6b635640c3db68190c6";
+    sha256 = "15rhjx3zlxdpyc82gpkbp0dsafcf6p734q61nywj6yx68i8jsnjn";
+  };
+
+  buildInputs = [ pythonPackages.pbr ];
+
+  propagatedBuildInputs = with pythonPackages; [
+    pycrypto
+    sqlalchemy9
+  ];
+
+  meta = {
+    homepage = http://morph.is;
+    description = "A distributed datastore";
+    maintainers = [ "Florian Paul Schmidt <mista.tapas@gmx.net>" ];
+    platforms = lib.platforms.all;
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0607bc278519..4e91d12c3eba 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2384,6 +2384,10 @@ let
     pythonPackages = python3Packages;
   };
 
+  morphis = callPackage ../applications/networking/morphis {
+    pythonPackages = python34Packages;
+  };
+
   nsjail = callPackage ../tools/security/nsjail {};
 
   nss_pam_ldapd = callPackage ../tools/networking/nss-pam-ldapd {};
