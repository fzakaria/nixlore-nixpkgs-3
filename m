From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] glances: Move to dedicated file
Date: Tue, 28 Feb 2017 10:56:58 +0000
Message-ID: <23266.patch.07dbcf1e69f9@nixpkgs.nixlore.dev>
In-Reply-To: <23266@nixpkgs.nixlore.dev>
References: <23266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23266/commits/07dbcf1e69f9da00b8750fa995881879393218a5
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/glances/default.nix | 31 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 ++
 pkgs/top-level/python-packages.nix    | 29 +------------------------
 3 files changed, 34 insertions(+), 28 deletions(-)
 create mode 100644 pkgs/tools/system/glances/default.nix

diff --git a/pkgs/tools/system/glances/default.nix b/pkgs/tools/system/glances/default.nix
new file mode 100644
index 000000000000..cec4e228b8b6
--- /dev/null
+++ b/pkgs/tools/system/glances/default.nix
@@ -0,0 +1,31 @@
+{ pythonPackages }:
+
+pythonPackages.buildPythonPackage rec {
+  name = "glances-${version}";
+  version = "2.8.2";
+  disabled = isPyPy;
+
+  src = pkgs.fetchFromGitHub {
+    owner = "nicolargo";
+    repo = "glances";
+    rev = "v${version}";
+    sha256 = "1jwaq9k6q8wn197wadiwid7d8aik24rhsypmcl5q0jviwkhhiri9";
+  };
+
+  doCheck = false;
+
+  buildInputs = with pythonPackages; [ unittest2 ];
+  propagatedBuildInputs = with pythonPackages; [ psutil setuptools bottle batinfo pkgs.hddtemp pysnmp ];
+
+  preConfigure = ''
+    sed -i 's/data_files\.append((conf_path/data_files.append(("etc\/glances"/' setup.py;
+  '';
+
+  meta = {
+    homepage = "http://nicolargo.github.io/glances/";
+    description = "Cross-platform curses-based monitoring tool";
+    license = licenses.lgpl3;
+    maintainers = with maintainers; [ koral ];
+  };
+};
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c5177932fda6..a9b2701b3dff 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -970,6 +970,8 @@ with pkgs;
 
   gist = callPackage ../tools/text/gist { };
 
+  glances = callPackage ../tools/system/glances { };
+
   glide = callPackage ../development/tools/glide { };
 
   glock = callPackage ../development/tools/glock { };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 07bb85632cce..eb97028b4f88 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12066,34 +12066,7 @@ in {
     };
   };
 
-  glances = buildPythonPackage rec {
-    name = "glances-${version}";
-    version = "2.9.1";
-    disabled = isPyPy;
-
-    src = pkgs.fetchFromGitHub {
-      owner = "nicolargo";
-      repo = "glances";
-      rev = "v${version}";
-      sha256 = "13pnim8zxqbw5b1jkl1ggqn2rg5kfwhznw42ckizrhg73ngy9yyp";
-    };
-
-    doCheck = false;
-
-    buildInputs = with self; [ unittest2 ];
-    propagatedBuildInputs = with self; [ psutil setuptools bottle batinfo pkgs.hddtemp pysnmp ];
-
-    preConfigure = ''
-      sed -i 's/data_files\.append((conf_path/data_files.append(("etc\/glances"/' setup.py;
-    '';
-
-    meta = {
-      homepage = "http://nicolargo.github.io/glances/";
-      description = "Cross-platform curses-based monitoring tool";
-      license = licenses.lgpl3;
-      maintainers = with maintainers; [ koral ];
-    };
-  };
+  glances = pkgs.glances;
 
   github3_py = buildPythonPackage rec {
     name = "github3.py-${version}";
