From: "Ilya Kolpakov" <ilya.kolpakov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python-i3ipc: init at 1.3.0
Date: Sat, 25 Nov 2017 16:14:03 +0000
Message-ID: <32030.patch.756d6fe5e0b4@nixpkgs.nixlore.dev>
In-Reply-To: <32030@nixpkgs.nixlore.dev>
References: <32030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32030/commits/756d6fe5e0b4e742247a0f3c9d8fc90a343564ec
X-GitHub-Login: 1pakch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/i3ipc/default.nix          | 28 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/python-modules/i3ipc/default.nix

diff --git a/pkgs/development/python-modules/i3ipc/default.nix b/pkgs/development/python-modules/i3ipc/default.nix
new file mode 100644
index 000000000000..16719b12ff37
--- /dev/null
+++ b/pkgs/development/python-modules/i3ipc/default.nix
@@ -0,0 +1,28 @@
+{ pkgs, buildPythonPackage, enum-compat }:
+
+let
+  version = "1.3.0";
+  sha256 = "1rw9mq18np6bf8xp8vvc21bi5q8xjmj8dck2vsa1hy8bk434259m";
+
+in buildPythonPackage rec {
+  name = "i3ipc-${version}";
+  inherit version;
+
+  src = pkgs.fetchFromGitHub {
+    owner = "acrisci";
+    repo = "i3ipc-python";
+    rev = "refs/tags/v${version}";
+    inherit sha256;
+    fetchSubmodules = true; # because a tag is used
+  };
+
+  doCheck = false;
+
+  propagatedBuildInputs = [ enum-compat ];
+
+  meta = {
+    homepage = "https://github.com/acrisci/i3ipc-python";
+    description = "An improved library to control i3wm";
+    license = pkgs.lib.licenses.bsd3;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 302e9dec1b92..16c117edc23e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5879,6 +5879,8 @@ in {
     };
   };
 
+  i3ipc = callPackage ../development/python-modules/i3ipc { };
+
   jdcal = buildPythonPackage rec {
     version = "1.0";
     name = "jdcal-${version}";
