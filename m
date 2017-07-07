From: "Niklas Thorne" <notrupertthorne@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] git-big-picture: init at 0.9.0
Date: Fri, 07 Jul 2017 12:13:42 +0000
Message-ID: <27206.patch.17dbed4c070d@nixpkgs.nixlore.dev>
In-Reply-To: <27206@nixpkgs.nixlore.dev>
References: <27206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27206/commits/17dbed4c070d8a839f7dbe85d3ad4744576c1553
X-GitHub-Login: nthorne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../git-and-tools/git-big-picture/default.nix | 23 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/applications/version-management/git-and-tools/git-big-picture/default.nix

diff --git a/pkgs/applications/version-management/git-and-tools/git-big-picture/default.nix b/pkgs/applications/version-management/git-and-tools/git-big-picture/default.nix
new file mode 100644
index 000000000000..509a1b42cfa7
--- /dev/null
+++ b/pkgs/applications/version-management/git-and-tools/git-big-picture/default.nix
@@ -0,0 +1,23 @@
+{ fetchgit, python2Packages, stdenv, git, graphviz }:
+
+python2Packages.buildPythonApplication rec {
+    pname = "git-big-picture";
+    version = "0.9.0";
+
+    name = "${pname}-${version}";
+
+    src = fetchgit {
+      url = "https://github.com/esc/${pname}.git";
+      rev = "fbe3b9504e255da859067fd58e90d849d63e5381";
+      sha256 = "1h283gzs4nx8lrarmr454zza52cilmnbdrqn1n33v3cn1rayl3c9";
+    };
+
+  propagatedBuildInputs = [ git graphviz ];
+
+  meta = {
+    description = "Tool for visualization of Git repositories.";
+    homepage = https://github.com/esc/git-big-picture;
+    license = stdenv.lib.licenses.gpl3;
+    platforms = stdenv.lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 28f449d134be..bf801305ccb9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2063,6 +2063,8 @@ with pkgs;
 
   gifsicle = callPackage ../tools/graphics/gifsicle { };
 
+  git-big-picture = callPackage ../applications/version-management/git-and-tools/git-big-picture { };
+
   git-crecord = callPackage ../applications/version-management/git-crecord { };
 
   git-lfs = callPackage ../applications/version-management/git-lfs { };
