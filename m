From: "Kirill Elagin" <kirelagin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fsfe-reuse: Init at 0.3.4
Date: Mon, 15 Apr 2019 14:19:27 +0000
Message-ID: <59609.patch.62123eef1eb7@nixpkgs.nixlore.dev>
In-Reply-To: <59609@nixpkgs.nixlore.dev>
References: <59609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59609/commits/62123eef1eb7084aab31141b3a816e249064e5b9
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/fsfe-reuse/default.nix | 28 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/tools/fsfe-reuse/default.nix

diff --git a/pkgs/development/tools/fsfe-reuse/default.nix b/pkgs/development/tools/fsfe-reuse/default.nix
new file mode 100644
index 000000000000..77ee8440edaa
--- /dev/null
+++ b/pkgs/development/tools/fsfe-reuse/default.nix
@@ -0,0 +1,28 @@
+{ stdenv, python3Packages, fetchFromGitLab }:
+
+with python3Packages;
+
+python3Packages.buildPythonApplication rec {
+  name = "${pname}-${version}";
+  pname = "fsfe-reuse";
+  version = "0.3.4";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0qwwzlm2fnw88m0xs0v61l46vlfhwyih1s6bj7fg4ivhjcgz0hq7";
+  };
+
+  propagatedBuildInputs = with python3Packages; [ chardet debian pygit2 ];
+
+  checkInputs = with python3Packages; [ tox ];
+
+  # needs tox
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    description = "reuse is a tool for compliance with the REUSE Initiative recommendations.";
+    homepage = "https://reuse.gitlab.io/";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ kirelagin ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e70651de84ca..987fe257f81a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2916,6 +2916,8 @@ in
 
   fsarchiver = callPackage ../tools/archivers/fsarchiver { };
 
+  fsfe-reuse = callPackage ../development/tools/fsfe-reuse { };
+
   fsfs = callPackage ../tools/filesystems/fsfs { };
 
   fstl = qt5.callPackage ../applications/graphics/fstl { };
