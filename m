From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] b4: init at 0.4.0
Date: Sat, 02 May 2020 08:50:36 +0000
Message-ID: <86558.patch.7eee6ac4b040@nixpkgs.nixlore.dev>
In-Reply-To: <86558@nixpkgs.nixlore.dev>
References: <86558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86558/commits/7eee6ac4b0401e3c064e615a60607d8a7284d4ba
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 .../git-and-tools/b4/default.nix              | 32 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/applications/version-management/git-and-tools/b4/default.nix

diff --git a/pkgs/applications/version-management/git-and-tools/b4/default.nix b/pkgs/applications/version-management/git-and-tools/b4/default.nix
new file mode 100644
index 000000000000..751834994795
--- /dev/null
+++ b/pkgs/applications/version-management/git-and-tools/b4/default.nix
@@ -0,0 +1,32 @@
+{ stdenv, buildPythonApplication, fetchgit, lib, isPy27,
+requests }:
+
+buildPythonApplication rec {
+  pname = "b4";
+  version = "0.4.0";
+  disabled = isPy27;
+
+  src = fetchgit {
+    url = "https://git.kernel.org/pub/scm/utils/b4/b4.git";
+    sha256 = "022i4abpp2q79pn5lg9gi4zy51m18mm4q7f4w36dkfvyd6n60dfm";
+  };
+
+  propagatedBuildInputs = [ requests ];
+
+  meta = with stdenv.lib; {
+    description = "A tool to work with public-inbox and patch archives";
+    longDescription = ''
+      This is a helper utility to work with patches made available via a
+      public-inbox archive like lore.kernel.org. It is written to make it
+      easier to participate in a patch-based workflows, like those used in
+      the Linux kernel development.
+
+      The name "b4" was chosen for ease of typing and because B-4 was the
+      precursor to Lore and Data in the Star Trek universe.
+    '';
+    homepage = "https://git.kernel.org/pub/scm/utils/b4/b4.git/";
+    license = licenses.gpl2;
+    maintainers = with maintainers; [ matthiasbeyer ];
+  };
+}
+
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 755c724e275e..9aa34e0062b8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -490,6 +490,8 @@ in {
 
   azure-multiapi-storage = callPackage ../development/python-modules/azure-multiapi-storage { };
 
+  b4 = callPackage ../applications/version-management/git-and-tools/b4 { };
+
   backports_csv = callPackage ../development/python-modules/backports_csv {};
 
   backports-shutil-which = callPackage ../development/python-modules/backports-shutil-which {};
