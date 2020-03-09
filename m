From: "Bignaux Ronan" <ronan@aimao.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pythonPackages.pysol_cards: init at 0.8.8
Date: Mon, 09 Mar 2020 21:23:52 +0000
Message-ID: <82183.patch.98358f42bdc1@nixpkgs.nixlore.dev>
In-Reply-To: <82183@nixpkgs.nixlore.dev>
References: <82183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82183/commits/98358f42bdc131f8aadf0b25f487119c867c2f0d
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pysol_cards/default.nix    | 25 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/python-modules/pysol_cards/default.nix

diff --git a/pkgs/development/python-modules/pysol_cards/default.nix b/pkgs/development/python-modules/pysol_cards/default.nix
new file mode 100644
index 000000000000..b488d7a78ea8
--- /dev/null
+++ b/pkgs/development/python-modules/pysol_cards/default.nix
@@ -0,0 +1,25 @@
+{ stdenv, fetchPypi, python }:
+
+python.pkgs.buildPythonPackage rec {
+  pname   = "pysol_cards";
+  version = "0.8.8";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0w0waj7r1kqlpic6g3pyg4208i393gc0zxb6n6k0vqhm6nivdcs5";
+  };
+
+  propagatedBuildInputs = with python.pkgs; [ pbr random2 six ];
+
+  ## Need to fix test deps, relies on stestr and a few other packages that aren't available on nixpkgs
+  #checkInputs = with python.pkgs; [ pbr testtools stestr ];
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    homepage = "https://github.com/shlomif/pysol_cards";
+    description = "Allow the python developer to generate the initial deals of some PySol FC games";
+    license = licenses.mit; # expat version
+    maintainers = with maintainers; [ genesis ];
+  };
+
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bf5918c27480..73f386d998e8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5130,6 +5130,8 @@ in {
 
   pysocks = callPackage ../development/python-modules/pysocks { };
 
+  pysol_cards = callPackage ../development/python-modules/pysol_cards { };
+
   python_fedora = callPackage ../development/python-modules/python_fedora {};
 
   python-simple-hipchat = callPackage ../development/python-modules/python-simple-hipchat {};
