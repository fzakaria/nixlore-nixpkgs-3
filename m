From: "Manuel Mendez" <mmendez534@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.git-revise: init at 0.4.2
Date: Wed, 07 Aug 2019 16:08:42 +0000
Message-ID: <66280.patch.55f2e5e69892@nixpkgs.nixlore.dev>
In-Reply-To: <66280@nixpkgs.nixlore.dev>
References: <66280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66280/commits/55f2e5e69892c160af2a95491897ba3918f19e27
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/git-revise/default.nix     | 24 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/python-modules/git-revise/default.nix

diff --git a/pkgs/development/python-modules/git-revise/default.nix b/pkgs/development/python-modules/git-revise/default.nix
new file mode 100644
index 000000000000..2df835ff8320
--- /dev/null
+++ b/pkgs/development/python-modules/git-revise/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, fetchPypi, buildPythonPackage
+, black, pylint, pytest
+}:
+
+buildPythonPackage rec {
+  pname = "git-revise";
+  version = "0.4.2";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1mq1fh8m6jxl052d811cgpl378hiq20a8zrhdjn0i3dqmxrcb8vs";
+  };
+
+  checkInputs = [
+    black pylint pytest
+  ];
+
+  meta = with stdenv.lib; {
+    homepage = https://github.com/mystor/git-revise;
+    license = [ licenses.mit ];
+    description = "A handy tool for doing efficient in-memory commit rebases & fixups";
+    maintainers = [ maintainers.mmlb ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d782de82e4d6..30a1064507a8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2306,6 +2306,8 @@ in {
     inherit (pkgs.gitAndTools) git-annex;
   };
 
+  git-revise = callPackage ../development/python-modules/git-revise { };
+
   python-gitlab = callPackage ../development/python-modules/python-gitlab { };
 
   google-cloud-sdk = callPackage ../tools/admin/google-cloud-sdk { };
