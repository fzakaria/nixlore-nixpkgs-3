From: "Sirio Balmelli" <sirio@b-ad.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-filter-repo: add package to git-and-tools
Date: Thu, 13 Feb 2020 16:28:14 +0000
Message-ID: <80028.patch.786c56c7e22d@nixpkgs.nixlore.dev>
In-Reply-To: <80028@nixpkgs.nixlore.dev>
References: <80028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80028/commits/786c56c7e22db00f5a80b88f51c1fa413a8117bd
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a platform-agnostic tool to handle git history rewriting.
It is recommended as a replacement for git-filter-branch in
the official Git docs: https://git-scm.com/docs/git-filter-branch/en

Signed-off-by: Sirio Balmelli <sirio@b-ad.ch>
---
 .../git-and-tools/default.nix                 |  4 +++
 .../git-and-tools/git-filter-repo/default.nix | 35 +++++++++++++++++++
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/applications/version-management/git-and-tools/git-filter-repo/default.nix

diff --git a/pkgs/applications/version-management/git-and-tools/default.nix b/pkgs/applications/version-management/git-and-tools/default.nix
index fc3af0a933bb..9d6e81e8b8ed 100644
--- a/pkgs/applications/version-management/git-and-tools/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/default.nix
@@ -95,6 +95,10 @@ let
 
   git-extras = callPackage ./git-extras { };
 
+  git-filter-repo = callPackage ./git-filter-repo {
+    inherit git python3;
+  };
+
   git-gone = callPackage ./git-gone {
     inherit (darwin.apple_sdk.frameworks) Security;
   };
diff --git a/pkgs/applications/version-management/git-and-tools/git-filter-repo/default.nix b/pkgs/applications/version-management/git-and-tools/git-filter-repo/default.nix
new file mode 100644
index 000000000000..691aa48ce3b8
--- /dev/null
+++ b/pkgs/applications/version-management/git-and-tools/git-filter-repo/default.nix
@@ -0,0 +1,35 @@
+{ stdenv, git, python3 }:
+
+stdenv.mkDerivation rec {
+  pname = "git-filter-repo";
+  version = "2.25.0";
+
+  # do NOT fetch the git repo directly:
+  # the 'master' branch is missing documentation files,
+  # and the Makefile borks attempting to use git to check them out
+  src = fetchTarball {
+    url = "https://github.com/newren/${pname}/releases/download/v${version}/${pname}-${version}.tar.xz";
+    sha256 = "10wx1px9hkxxn7li4j97a069sbcyc4za0kzz4v8ij8y0hdxgfhk5";
+  };
+
+  propagatedBuildInputs = [ git python3 ];
+
+  # attempts to call python's coverage framework; needs perl, fails with missing modules ... messy
+  doCheck = false;
+
+  # Makefile makes a mess of this, assumes the Python version etc
+  # ... also, the python setup.py is broken: ignore both
+  installPhase = ''
+    install -Dv ./Documentation/man1/git-filter-repo.1 "$out"/share/man/man1/git-filter-repo.1
+    install -Dv ./Documentation/html/git-filter-repo.html "$out"/share/doc/git-doc/git-filter-repo.html
+    install -Dv ./git-filter-repo "$out"/bin/git-filter-repo
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Quickly rewrite git repository history (filter-branch replacement)";
+    homepage = https://github.com/newren/git-filter-repo;
+    license = licenses.mit;
+    maintainers = [ "https://github.com/newren" ];
+    platforms = platforms.all;
+  };
+}
