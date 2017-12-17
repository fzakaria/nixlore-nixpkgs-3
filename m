From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/17] pythonPackages.papis-python-rofi: init at 1.0.1
Date: Sun, 17 Dec 2017 14:34:47 +0000
Message-ID: <32760.patch.b2960d2063ee@nixpkgs.nixlore.dev>
In-Reply-To: <32760@nixpkgs.nixlore.dev>
References: <32760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32760/commits/b2960d2063eef162335ec7faa741f5a1f4548380
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../papis-python-rofi/default.nix             | 21 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  3 +++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/development/python-modules/papis-python-rofi/default.nix

diff --git a/pkgs/development/python-modules/papis-python-rofi/default.nix b/pkgs/development/python-modules/papis-python-rofi/default.nix
new file mode 100644
index 000000000000..aa87d30a941b
--- /dev/null
+++ b/pkgs/development/python-modules/papis-python-rofi/default.nix
@@ -0,0 +1,21 @@
+{ buildPythonPackage , fetchPypi , python , stdenv }:
+
+buildPythonPackage rec {
+  pname = "papis-python-rofi";
+  version = "1.0.1";
+  name = "${pname}-${version}";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1izz0061p1xxyga3b9i4lgjd5yzjyaxa4qpff1ls9arixb90nr34";
+  };
+
+  meta = {
+    homepage    = https://github.com/alejandrogallo/python-rofi;
+    description = "Create simple GUIs using the Rofi application";
+    license     = stdenv.lib.licenses.mit;
+    maintainers = with stdenv.lib.maintainers; [ matthiasbeyer ];
+    platforms   = stdenv.lib.platforms.unix;
+  };
+}
+
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 59accf943d92..e90a6614a6fd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6056,6 +6056,9 @@ in {
 
   paperwork-backend = callPackage ../applications/office/paperwork/backend.nix { };
 
+
+  papis-python-rofi = callPackage ../development/python-modules/papis-python-rofi { };
+
   pathspec = callPackage ../development/python-modules/pathspec { };
 
   pathtools = buildPythonPackage rec {
