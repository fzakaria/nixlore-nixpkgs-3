From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] python3.pkgs.translate-toolkit: init at 2.3.0
Date: Sat, 20 Oct 2018 00:10:49 +0000
Message-ID: <48726.patch.4077b2e9febe@nixpkgs.nixlore.dev>
In-Reply-To: <48726@nixpkgs.nixlore.dev>
References: <48726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48726/commits/4077b2e9febeb1cca7dbfb53b31a8397cf1ac28d
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../translate-toolkit/default.nix             | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/translate-toolkit/default.nix

diff --git a/pkgs/development/python-modules/translate-toolkit/default.nix b/pkgs/development/python-modules/translate-toolkit/default.nix
new file mode 100644
index 000000000000..47749b70b13f
--- /dev/null
+++ b/pkgs/development/python-modules/translate-toolkit/default.nix
@@ -0,0 +1,38 @@
+{ stdenv
+, fetchPypi
+, buildPythonPackage
+, six
+, diff-match-patch
+, lxml
+, python-Levenshtein
+, chardet
+, pycountry
+, pytest
+}:
+
+buildPythonPackage rec {
+  pname = "translate-toolkit";
+  version = "2.3.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1jscg7mc7i22szfmg7r7b3msgk5w6cpx9fi4kr1dbwpx36j2acvn";
+  };
+
+  propagatedBuildInputs = [
+    six diff-match-patch lxml python-Levenshtein chardet pycountry
+  ];
+  checkInputs = [ pytest ];
+
+  # test_xliff_conformance requires network
+  checkPhase = ''
+    py.test -k 'not test_xliff_conformance' tests
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Useful localization tools for building localization & translation systems";
+    homepage = https://toolkit.translatehouse.org/;
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ phile314 jtojnar ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 352c6f46d9ea..14c09806db2a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4589,6 +4589,8 @@ in {
 
   tracing = callPackage ../development/python-modules/tracing { };
 
+  translate-toolkit = callPackage ../development/python-modules/translate-toolkit { };
+
   translationstring = callPackage ../development/python-modules/translationstring { };
 
   ttystatus = callPackage ../development/python-modules/ttystatus { };
