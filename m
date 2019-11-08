From: "Pamplemousse" <xav.maso@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.distances: init at 1.5.0
Date: Fri, 08 Nov 2019 22:32:09 +0000
Message-ID: <73079.patch.071766c0ffbd@nixpkgs.nixlore.dev>
In-Reply-To: <73079@nixpkgs.nixlore.dev>
References: <73079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73079/commits/071766c0ffbd45ad46cfafd8091212abb1a9d198
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dictances/default.nix      | 27 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/python-modules/dictances/default.nix

diff --git a/pkgs/development/python-modules/dictances/default.nix b/pkgs/development/python-modules/dictances/default.nix
new file mode 100644
index 000000000000..4880026d004e
--- /dev/null
+++ b/pkgs/development/python-modules/dictances/default.nix
@@ -0,0 +1,27 @@
+{ buildPythonPackage
+, fetchPypi
+, isPy3k
+, lib
+}:
+
+buildPythonPackage rec {
+  pname = "dictances";
+  version = "1.5.1";
+
+  disabled = !isPy3k;
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1xc89j6n5j9i8jk6qv2y87wcny3aq5g06w26b91z1ycm8mkyayzy";
+  };
+
+  # Missing some nixpkgs
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Distances and divergences between distributions implemented in python";
+    homepage = "https://github.com/LucaCappelletti94/dictances";
+    license = licenses.mit;
+    maintainers = [ maintainers.pamplemousse ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f9df5646d8eb..ae51218d3c19 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -525,6 +525,8 @@ in {
 
   dkimpy = callPackage ../development/python-modules/dkimpy { };
 
+  dictances = callPackage ../development/python-modules/dictances { };
+
   dictionaries = callPackage ../development/python-modules/dictionaries { };
 
   diff_cover = callPackage ../development/python-modules/diff_cover { };
