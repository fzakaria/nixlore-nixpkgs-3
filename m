From: "Farkas, Arnold" <arnold.farkas@worldquant.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.gitlab: init at 1.0.2
Date: Tue, 28 Jan 2020 09:41:39 +0000
Message-ID: <78675.patch.d43957dd94e6@nixpkgs.nixlore.dev>
In-Reply-To: <78675@nixpkgs.nixlore.dev>
References: <78675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78675/commits/d43957dd94e684e2044307d35752b581bb09f871
X-GitHub-Login: arnoldfarkas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/gitlab/default.nix         | 19 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/development/python-modules/gitlab/default.nix

diff --git a/pkgs/development/python-modules/gitlab/default.nix b/pkgs/development/python-modules/gitlab/default.nix
new file mode 100644
index 000000000000..822497291754
--- /dev/null
+++ b/pkgs/development/python-modules/gitlab/default.nix
@@ -0,0 +1,19 @@
+{ lib, buildPythonPackage, fetchPypi, requests }:
+
+buildPythonPackage rec {
+  pname = "gitlab";
+  version = "1.0.2";
+  
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "28425cd714fd1e4bc6b275acade5367bea869be85ac23ca5bd984375e742d172";
+  };
+  propagatedBuildInputs = [ requests ];
+  
+  meta = with lib; {
+    description = "GitLab user Details";
+    homepage = "https://yoginth.ml";
+    license = licenses.mit;
+    maintainers = [ maintainers.arnoldfarkas ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index df480391e13d..fd0a7ad3bebf 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -704,6 +704,8 @@ in {
 
   gin-config = callPackage ../development/python-modules/gin-config { };
 
+  gitlab = callPackage ../development/python-modules/gitlab { };
+  
   globus-sdk = callPackage ../development/python-modules/globus-sdk { };
 
   glymur = callPackage ../development/python-modules/glymur { };
