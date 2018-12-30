From: "Jaanus Torp" <jaanus@saun.ee>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] chevron: init at 0.13.1
Date: Sun, 30 Dec 2018 23:31:39 +0000
Message-ID: <53094.patch.91eb803dd9f9@nixpkgs.nixlore.dev>
In-Reply-To: <53094@nixpkgs.nixlore.dev>
References: <53094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53094/commits/91eb803dd9f9caf8f4df25dc4b51fafb6491e185
X-GitHub-Login: jnsaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/chevron/default.nix        | 21 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/development/python-modules/chevron/default.nix

diff --git a/pkgs/development/python-modules/chevron/default.nix b/pkgs/development/python-modules/chevron/default.nix
new file mode 100644
index 000000000000..dcc4a67958d2
--- /dev/null
+++ b/pkgs/development/python-modules/chevron/default.nix
@@ -0,0 +1,21 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+}:
+
+buildPythonPackage rec {
+  pname = "chevron";
+  version = "0.13.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "f95054a8b303268ebf3efd6bdfc8c1b428d3fc92327913b4e236d062ec61c989";
+  };
+
+  meta = with lib; {
+    description = "Mustache templating language renderer";
+    homepage = https://github.com/noahmorrison/chevron;
+    license = licenses.mit;
+    maintainers = with maintainers; [ jnsaff ];
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ec86a570c7cb..cc1960d9ee47 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -290,6 +290,8 @@ in {
 
   chalice = callPackage ../development/python-modules/chalice { };
 
+  chevron = callPackage ../development/python-modules/chevron { };
+
   clustershell = callPackage ../development/python-modules/clustershell { };
 
   cozy = callPackage ../development/python-modules/cozy { };
