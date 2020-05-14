From: "Oleksii Filonenko" <brightone@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] pythonPackages.asteval: init at 0.9.18
Date: Thu, 14 May 2020 07:47:31 +0000
Message-ID: <87793.patch.0b04f1a4335d@nixpkgs.nixlore.dev>
In-Reply-To: <87793@nixpkgs.nixlore.dev>
References: <87793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87793/commits/0b04f1a4335d74e1387a8da60aa92a6199ab7d1e
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/asteval/default.nix        | 30 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/python-modules/asteval/default.nix

diff --git a/pkgs/development/python-modules/asteval/default.nix b/pkgs/development/python-modules/asteval/default.nix
new file mode 100644
index 000000000000..66eb6106bf0d
--- /dev/null
+++ b/pkgs/development/python-modules/asteval/default.nix
@@ -0,0 +1,30 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pytest
+}:
+
+buildPythonPackage rec {
+  pname = "asteval";
+  version = "0.9.18";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "11mw14rd12alqd3p038wijlwmfv81gwd2w4viypcghkjia5y2r2x";
+  };
+
+  checkInputs = [
+    pytest
+  ];
+
+  checkPhase = ''
+    pytest
+  '';
+
+  meta = with lib; {
+    description = "Minimalistic evaluator of python expression using ast module";
+    homepage = "https://github.com/newville/asteval";
+    license = licenses.mit;
+    maintainers = with maintainers; [ filalex77 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 513b5876bf0f..c28a366b5e76 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -226,6 +226,8 @@ in {
 
   aspy-yaml = callPackage ../development/python-modules/aspy.yaml { };
 
+  asteval = callPackage ../development/python-modules/asteval { };
+
   astral = callPackage ../development/python-modules/astral { };
 
   astropy = callPackage ../development/python-modules/astropy { };
