From: "Cole Mickens" <cole.mickens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] pythonPackages.braviarc-homeassistant: init at 0.3.7.dev0
Date: Fri, 17 Jan 2020 08:20:49 +0000
Message-ID: <77883.patch.52dfb61922ce@nixpkgs.nixlore.dev>
In-Reply-To: <77883@nixpkgs.nixlore.dev>
References: <77883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77883/commits/52dfb61922ced84431ba8852156249c88ba154a6
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../braviarc-homeassistant/default.nix        | 22 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/development/python-modules/braviarc-homeassistant/default.nix

diff --git a/pkgs/development/python-modules/braviarc-homeassistant/default.nix b/pkgs/development/python-modules/braviarc-homeassistant/default.nix
new file mode 100644
index 000000000000..d3f88c63d8e6
--- /dev/null
+++ b/pkgs/development/python-modules/braviarc-homeassistant/default.nix
@@ -0,0 +1,22 @@
+{ lib, buildPythonPackage, fetchPypi, requests }:
+
+buildPythonPackage rec {
+  pname = "braviarc-homeassistant";
+  version = "0.3.7.dev0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0ylv76xc7a538m5520y32daglcysnpxxbvff2kh179jzp78k27qb";
+  };
+
+  propagatedBuildInputs = [ requests ];
+
+  doCheck = false;
+
+  meta = with lib; {
+    homepage = "https://pypi.org/project/braviarc-homeassistant";
+    description = "(braviarc pkged for pypi?)";
+    license = licenses.mit;
+    maintainers = with maintainers; [ colemickens ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c2d846ff4f07..5724470f75c3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -492,6 +492,8 @@ in {
 
   boltons = callPackage ../development/python-modules/boltons { };
 
+  braviarc = callPackage ../development/python-modules/braviarc-homeassistant { };
+
   braintree = callPackage ../development/python-modules/braintree { };
 
   django-sesame = callPackage ../development/python-modules/django-sesame { };
