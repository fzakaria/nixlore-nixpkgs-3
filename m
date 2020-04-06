From: "Tony Olagbaiye" <me@fron.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.psycopg2cffi: init at 2.8.1
Date: Mon, 06 Apr 2020 13:18:27 +0000
Message-ID: <84466.patch.a95aaa617429@nixpkgs.nixlore.dev>
In-Reply-To: <84466@nixpkgs.nixlore.dev>
References: <84466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84466/commits/a95aaa617429069303c74bd3b651e68f6523b9aa
X-GitHub-Login: bqv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/psycopg2cffi/default.nix   | 23 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/python-modules/psycopg2cffi/default.nix

diff --git a/pkgs/development/python-modules/psycopg2cffi/default.nix b/pkgs/development/python-modules/psycopg2cffi/default.nix
new file mode 100644
index 000000000000..9113fbda28e8
--- /dev/null
+++ b/pkgs/development/python-modules/psycopg2cffi/default.nix
@@ -0,0 +1,23 @@
+{ stdenv, lib, buildPythonPackage, fetchPypi, cffi, postgresql, openssl, six }:
+
+buildPythonPackage rec {
+  pname = "psycopg2cffi";
+  version = "2.8.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0yc0cxxkfr35kd959wsagxfhy6ikbix71rp9x0rmn858fxa4vapw";
+  };
+
+  buildInputs = [ six ] ++ lib.optional stdenv.isDarwin openssl;
+  nativeBuildInputs = [ cffi postgresql ];
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = "PostgreSQL database adapter for the Python programming language";
+    license = with licenses; [ lgpl3 ];
+    homepage = "http://github.com/chtd/psycopg2cffi/";
+    maintainers = with maintainers; [ bqv ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5dfa945ac582..8d21ef412092 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4986,6 +4986,8 @@ in {
 
   psycopg2 = callPackage ../development/python-modules/psycopg2 {};
 
+  psycopg2cffi = callPackage ../development/python-modules/psycopg2cffi {};
+
   ptpython = callPackage ../development/python-modules/ptpython {
     prompt_toolkit = self.prompt_toolkit;
   };
