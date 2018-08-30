From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/41] pythonPackages.pytestrunner: failed attempt at enabling tests
Date: Thu, 30 Aug 2018 15:58:31 +0000
Message-ID: <45792.patch.5cd7db46d254@nixpkgs.nixlore.dev>
In-Reply-To: <45792@nixpkgs.nixlore.dev>
References: <45792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45792/commits/5cd7db46d25401e586c253b11fb10bc11471a54c
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytestrunner/default.nix           | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/python-modules/pytestrunner/default.nix b/pkgs/development/python-modules/pytestrunner/default.nix
index 71b1260a5407..4d9b9b761577 100644
--- a/pkgs/development/python-modules/pytestrunner/default.nix
+++ b/pkgs/development/python-modules/pytestrunner/default.nix
@@ -11,6 +11,17 @@ buildPythonPackage rec {
 
   buildInputs = [ setuptools_scm pytest ];
 
+  postPatch = ''
+    rm pytest.ini
+  '';
+
+  checkPhase = ''
+    py.test tests
+  '';
+
+  # Fixture not found
+  doCheck = false;
+
   meta = with stdenv.lib; {
     description = "Invoke py.test as distutils command with dependency resolution";
     homepage = https://bitbucket.org/pytest-dev/pytest-runner;
