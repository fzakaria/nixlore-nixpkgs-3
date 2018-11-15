From: "William Casarin" <jb55@jb55.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python: apply-default: init at 0.1.1
Date: Thu, 15 Nov 2018 02:42:03 +0000
Message-ID: <50382.patch.03ee97f0d439@nixpkgs.nixlore.dev>
In-Reply-To: <50382@nixpkgs.nixlore.dev>
References: <50382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50382/commits/03ee97f0d439c00f14c70f2934c993a2caccb4d7
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is needed by jsonrpcserver

Signed-off-by: William Casarin <jb55@jb55.com>
---
 .../python-modules/apply-defaults/default.nix | 19 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/development/python-modules/apply-defaults/default.nix

diff --git a/pkgs/development/python-modules/apply-defaults/default.nix b/pkgs/development/python-modules/apply-defaults/default.nix
new file mode 100644
index 000000000000..88d534f03e50
--- /dev/null
+++ b/pkgs/development/python-modules/apply-defaults/default.nix
@@ -0,0 +1,19 @@
+{ stdenv, buildPythonPackage, fetchPypi, pytest
+}:
+
+buildPythonPackage rec {
+  pname = "apply_defaults";
+  version = "0.1.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "b8c1bc511a0368dabe1af4d80b97186296e25182d7e371d920a9633cf6a2a385";
+  };
+
+  meta = with stdenv.lib; {
+    homepage = https://github.com/bcb/apply_defaults;
+    description = "Apply default values to functions";
+    license = licenses.free;
+    maintainers = with maintainers; [ jb55 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 15d6dc5105e4..3d691a85dbd8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -182,6 +182,8 @@ in {
 
   ansicolor = callPackage ../development/python-modules/ansicolor { };
 
+  apply-defaults = callPackage ../development/python-modules/apply-defaults { };
+
   argon2_cffi = callPackage ../development/python-modules/argon2_cffi { };
 
   asana = callPackage ../development/python-modules/asana { };
