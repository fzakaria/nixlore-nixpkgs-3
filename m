From: "Rory McNamara" <git@rorym.cnamara.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] pythonPackages.blessed: init at 1.14.1
Date: Sun, 25 Dec 2016 00:54:20 +0000
Message-ID: <21398.patch.f4a027b7b23b@nixpkgs.nixlore.dev>
In-Reply-To: <21398@nixpkgs.nixlore.dev>
References: <21398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21398/commits/f4a027b7b23bbc6543480fbfaa7b29c06770a504
X-GitHub-Login: psychomario
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/blessed/default.nix        | 28 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/python-modules/blessed/default.nix

diff --git a/pkgs/development/python-modules/blessed/default.nix b/pkgs/development/python-modules/blessed/default.nix
new file mode 100644
index 000000000000..4509b1f21171
--- /dev/null
+++ b/pkgs/development/python-modules/blessed/default.nix
@@ -0,0 +1,28 @@
+{
+stdenv, pkgs, python, wrapPython, buildPythonPackage,
+pytest, mock,
+wcwidth, six
+}:
+
+buildPythonPackage rec {
+  pname = "blessed";
+  name = "${pname}-${version}";
+  version = "1.14.1";
+  src = pkgs.fetchurl {
+    url = "mirror://pypi/b/${pname}/${name}.tar.gz";
+    sha256 = "0wy0na399swybp5bzys31pn57vg34bjsl0kv5zf496996gc8k8jq";
+  };
+  doCheck = false;
+  checkPhase = ''
+    py.test
+  '';
+  meta = with stdenv.lib; {
+    description = "A thin, practical wrapper around terminal styling, screen positioning, and keyboard input.";
+    homepage    = "https://github.com/jquast/blessed";
+    license     = licenses.mit;
+    platforms   = platforms.linux;
+  };
+  buildInputs = [ pytest mock ];
+  propagatedBuildInputs = [ wcwidth six ];
+  maintainer = with stdenv.lib.maintainers; [ psychomario ];
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cdd1dfae9ba1..8656c6e3aa45 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -31767,6 +31767,8 @@ EOF
 
   pysigset = callPackage ../development/python-modules/pysigset { };
 
+  blessed = callPackage ../development/python-modules/blessed { };
+
 });
 
 in fix' (extends overrides packages)
