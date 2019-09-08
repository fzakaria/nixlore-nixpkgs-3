From: "William Casarin" <jb55@jb55.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pylightning: init at 0.0.7.3
Date: Sun, 08 Sep 2019 13:28:05 +0000
Message-ID: <68311.patch.0cb04c9b4f93@nixpkgs.nixlore.dev>
In-Reply-To: <68311@nixpkgs.nixlore.dev>
References: <68311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68311/commits/0cb04c9b4f93622ebf98b564e5dc1dbd07576d05
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed for clightning plugins

Signed-off-by: William Casarin <jb55@jb55.com>
---
 .../python-modules/pylightning/default.nix    | 19 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/development/python-modules/pylightning/default.nix

diff --git a/pkgs/development/python-modules/pylightning/default.nix b/pkgs/development/python-modules/pylightning/default.nix
new file mode 100644
index 000000000000..6c21523d4e0b
--- /dev/null
+++ b/pkgs/development/python-modules/pylightning/default.nix
@@ -0,0 +1,19 @@
+{ stdenv, buildPythonPackage, fetchPypi }:
+
+buildPythonPackage rec {
+  version = "0.0.7.3";
+  pname = "pylightning";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "6a07b62b27e01baaf51165e2dfb8b7d1d47f61aef8304a9da3ca5081608a32c0";
+  };
+
+  meta = with stdenv.lib; {
+    description = "A Python client library for clightning";
+    homepage = https://github.com/ElementsProject/lightning;
+    license = licenses.mit;
+    maintainers = with maintainers; [ jb55 ];
+  };
+
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2e0ff367f9e7..11aa396843e1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4229,6 +4229,8 @@ in {
 
   pylibmc = callPackage ../development/python-modules/pylibmc {};
 
+  pylightning = callPackage ../development/python-modules/pylightning { };
+
   pymetar = callPackage ../development/python-modules/pymetar { };
 
   pysftp = callPackage ../development/python-modules/pysftp { };
