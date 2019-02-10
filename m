From: =?utf-8?q?G=C3=BCrkan_G=C3=BCr?= <gurkan.gur@innogames.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gita: init at 0.7.3
Date: Sun, 10 Feb 2019 18:22:25 +0000
Message-ID: <55533.patch.62421eaa7e06@nixpkgs.nixlore.dev>
In-Reply-To: <55533@nixpkgs.nixlore.dev>
References: <55533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55533/commits/62421eaa7e0602bd40a2ef3d1a8d3e6f277da0e6
X-GitHub-Login: seqizz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../git-and-tools/default.nix                 |  2 ++
 .../git-and-tools/gita/default.nix            | 24 +++++++++++++++++++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/applications/version-management/git-and-tools/gita/default.nix

diff --git a/pkgs/applications/version-management/git-and-tools/default.nix b/pkgs/applications/version-management/git-and-tools/default.nix
index 9ee5df118308..e7199543ad74 100644
--- a/pkgs/applications/version-management/git-and-tools/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/default.nix
@@ -38,6 +38,8 @@ let
 
   git-fame = callPackage ./git-fame {};
 
+  gita = callPackage ./gita {};
+
   # The full-featured Git.
   gitFull = gitBase.override {
     svnSupport = true;
diff --git a/pkgs/applications/version-management/git-and-tools/gita/default.nix b/pkgs/applications/version-management/git-and-tools/gita/default.nix
new file mode 100644
index 000000000000..6979a47cdfc1
--- /dev/null
+++ b/pkgs/applications/version-management/git-and-tools/gita/default.nix
@@ -0,0 +1,24 @@
+{ lib, python3Packages }:
+
+python3Packages.buildPythonApplication rec {
+  version = "0.7.3";
+  pname = "gita";
+
+  src = python3Packages.fetchPypi {
+    inherit pname version;
+    sha256 = "0ccqjf288513im7cvafiw4ypbp9s3z0avyzd4jzr13m38jrsss3r";
+  };
+
+  propagatedBuildInputs = with python3Packages; [
+    pyyaml
+  ];
+
+  doCheck = false;  # Releases don't include tests
+
+  meta = with lib; {
+    description = "A command-line tool to manage multiple git repos";
+    homepage = https://github.com/nosarthur/gita;
+    license = licenses.mit;
+    maintainers = with maintainers; [ seqizz ];
+  };
+}
