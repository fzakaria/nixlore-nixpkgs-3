From: "dawidsowa" <dawid_sowa@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kcc: init at 5.5.1
Date: Wed, 08 May 2019 14:57:41 +0000
Message-ID: <61146.patch.8b84ee218bcb@nixpkgs.nixlore.dev>
In-Reply-To: <61146@nixpkgs.nixlore.dev>
References: <61146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61146/commits/8b84ee218bcb3911167d1c105f423e0096bfbe01
X-GitHub-Login: dawidsowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/kcc/default.nix | 24 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/applications/graphics/kcc/default.nix

diff --git a/pkgs/applications/graphics/kcc/default.nix b/pkgs/applications/graphics/kcc/default.nix
new file mode 100644
index 000000000000..3be638520121
--- /dev/null
+++ b/pkgs/applications/graphics/kcc/default.nix
@@ -0,0 +1,24 @@
+{ lib, buildPythonApplication, fetchPypi, pythonAtLeast, pillow, pyqt5, psutil
+, python-slugify, raven
+}:
+
+buildPythonApplication rec {
+  pname = "kcc";
+  version = "5.5.1";
+
+  src = fetchPypi {
+    inherit version;
+    pname = "KindleComicConverter";
+    sha256 = "5dbee5dc5ee06a07316ae5ebaf21ffa1970094dbae5985ad735e2807ef112644";
+  };
+
+  disabled = !(pythonAtLeast "3.3");
+  propagatedBuildInputs = [ pillow pyqt5 psutil python-slugify raven ];
+
+  meta = {
+    description = "Python app to convert comic/manga files or folders to EPUB, Panel View MOBI or E-Ink optimized CBZ";
+    homepage = "https://kcc.iosphe.re";
+    license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [ dawidsowa ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 57ba1ab44dcc..0c5541d565ea 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9203,6 +9203,8 @@ in
 
   kati = callPackage ../development/tools/build-managers/kati { };
 
+  kcc = python3Packages.callPackage ../applications/graphics/kcc { };
+
   kconfig-frontends = callPackage ../development/tools/misc/kconfig-frontends {
     gperf = gperf_3_0;
   };
