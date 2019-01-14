From: "Roman Volosatovs" <rvolosatovs@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.fuzzywuzzy: Init at 0.17.0
Date: Mon, 14 Jan 2019 16:01:40 +0000
Message-ID: <53955.patch.01e445e1f90a@nixpkgs.nixlore.dev>
In-Reply-To: <53955@nixpkgs.nixlore.dev>
References: <53955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53955/commits/01e445e1f90a46db744b6f5cd6905399357874db
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fuzzywuzzy/default.nix     | 22 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/development/python-modules/fuzzywuzzy/default.nix

diff --git a/pkgs/development/python-modules/fuzzywuzzy/default.nix b/pkgs/development/python-modules/fuzzywuzzy/default.nix
new file mode 100644
index 000000000000..3deac26a44e1
--- /dev/null
+++ b/pkgs/development/python-modules/fuzzywuzzy/default.nix
@@ -0,0 +1,22 @@
+{ lib , buildPythonPackage , fetchPypi, pycodestyle }:
+
+buildPythonPackage rec {
+  pname = "fuzzywuzzy";
+  version = "0.17.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0qid283ysgzn3pm6pdm9dy9mghsa511dl5md80fwgq80vd3xwjbg";
+  };
+
+  propagatedBuildInputs = [
+    pycodestyle
+  ];
+
+  meta = with lib; {
+    description = "Fuzzy String Matching in Python";
+    homepage = https://github.com/seatgeek/fuzzywuzzy;
+    license = licenses.gpl20;
+    maintainers = with maintainers; [ rvolosatovs ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 923834df80cc..1fed585bb5ee 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4665,6 +4665,8 @@ in {
 
   funcy = callPackage ../development/python-modules/funcy { };
 
+  fuzzywuzzy = callPackage ../development/python-modules/fuzzywuzzy { };
+
   vxi11 = callPackage ../development/python-modules/vxi11 { };
 
   svg2tikz = callPackage ../development/python-modules/svg2tikz { };
