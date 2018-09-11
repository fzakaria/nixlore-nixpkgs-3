From: "Daniel Poelzleithner" <git@poelzi.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] git-annex-remote-googledrive: init at 0.11.1
Date: Tue, 11 Sep 2018 23:37:14 +0000
Message-ID: <46554.patch.456d8767ecad@nixpkgs.nixlore.dev>
In-Reply-To: <46554@nixpkgs.nixlore.dev>
References: <46554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46554/commits/456d8767ecad46b3e71bdbc0edb7572436c95a7c
X-GitHub-Login: poelzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../git-and-tools/default.nix                 |  2 ++
 .../git-annex-remote-googledrive/default.nix  | 22 +++++++++++++++++++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/applications/version-management/git-and-tools/git-annex-remote-googledrive/default.nix

diff --git a/pkgs/applications/version-management/git-and-tools/default.nix b/pkgs/applications/version-management/git-and-tools/default.nix
index 2093c86b050c..f5bee3b6b738 100644
--- a/pkgs/applications/version-management/git-and-tools/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/default.nix
@@ -56,6 +56,8 @@ let
 
   git-annex-remote-rclone = callPackage ./git-annex-remote-rclone { };
 
+  git-annex-remote-googledrive = callPackage ./git-annex-remote-googledrive { };
+
   # support for bugzilla
   git-bz = callPackage ./git-bz { };
 
diff --git a/pkgs/applications/version-management/git-and-tools/git-annex-remote-googledrive/default.nix b/pkgs/applications/version-management/git-and-tools/git-annex-remote-googledrive/default.nix
new file mode 100644
index 000000000000..e9d6e663d1d0
--- /dev/null
+++ b/pkgs/applications/version-management/git-and-tools/git-annex-remote-googledrive/default.nix
@@ -0,0 +1,22 @@
+#{ stdenv, pythonPackages, fetchPypi, rclone, makeWrapper }:
+{ stdenv, lib, python3 }:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "git-annex-remote-googledrive";
+  version = "0.11.1";
+
+  src = python3.pkgs.fetchPypi {
+    inherit pname version;
+    sha256 = "1vaycxmxhx8g797nzrnkmz5vbmjy4x7x3b7a2xb7yz6grgcxqgld";
+  };
+
+  buildInputs = [ ];
+  propagatedBuildInputs = [ python3.pkgs.pydrive python3.pkgs.annexremote python3.pkgs.tenacity ];
+
+  meta = with stdenv.lib; {
+    description = "Git annex remote for GoogleDrive";
+    license = licenses.lgpl3;
+    maintainers = with maintainers; [ poelzi ];
+  };
+
+}
