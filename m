From: "Peter Marheine" <peter@taricorp.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/23] rebulk_0_8: init at 0.8.2
Date: Fri, 01 Sep 2017 16:40:06 +0000
Message-ID: <28858.patch.dd07c1c9ad22@nixpkgs.nixlore.dev>
In-Reply-To: <28858@nixpkgs.nixlore.dev>
References: <28858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28858/commits/dd07c1c9ad22c3f1eb0bcf25fb7db4805e29d898
X-GitHub-Login: tari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/rebulk/0_8.nix | 23 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  1 +
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/development/python-modules/rebulk/0_8.nix

diff --git a/pkgs/development/python-modules/rebulk/0_8.nix b/pkgs/development/python-modules/rebulk/0_8.nix
new file mode 100644
index 000000000000..e9737d3e051e
--- /dev/null
+++ b/pkgs/development/python-modules/rebulk/0_8.nix
@@ -0,0 +1,23 @@
+{ stdenv, buildPythonPackage, fetchPypi, pytest, pytestrunner, six, regex}:
+
+buildPythonPackage rec {
+  pname = "rebulk";
+  version = "0.8.2";
+  name = "${pname}-${version}";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "06j081k8l1i4z19xpaxx716sayh1gpb8kx7s8qfs4ybvv8dr02cc";
+  };
+
+  # Some kind of trickery with imports that doesn't work.
+  doCheck = false;
+  buildInputs = [ pytest pytestrunner ];
+  propagatedBuildInputs = [ six regex ];
+
+  meta = with stdenv.lib; {
+    homepage = https://github.com/Toilal/rebulk/;
+    license = licenses.mit;
+    description = "Advanced string matching from simple patterns";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ade677a0713d..c1cf3a4fc44b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10744,6 +10744,7 @@ in {
   guessit_2_0 = callPackage ../development/python-modules/guessit/2_0.nix {};
 
   rebulk = callPackage ../development/python-modules/rebulk { };
+  rebulk_0_8 = callPackage ../development/python-modules/rebulk/0_8.nix {};
 
   gunicorn = callPackage ../development/python-modules/gunicorn.nix { };
 
