From: "Serge Bazanski" <serge@bazanski.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dazel: init at 0.0.36
Date: Thu, 25 Jul 2019 13:56:35 +0000
Message-ID: <65377.patch.5396b6281e2a@nixpkgs.nixlore.dev>
In-Reply-To: <65377@nixpkgs.nixlore.dev>
References: <65377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65377/commits/5396b6281e2a12af0fd9558c2da57f1e1613b8c3
X-GitHub-Login: q3k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/dazel/default.nix | 19 +++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/development/tools/dazel/default.nix

diff --git a/pkgs/development/tools/dazel/default.nix b/pkgs/development/tools/dazel/default.nix
new file mode 100644
index 000000000000..88bde366f45b
--- /dev/null
+++ b/pkgs/development/tools/dazel/default.nix
@@ -0,0 +1,19 @@
+{ stdenv, buildPythonApplication, fetchPypi }:
+buildPythonApplication rec {
+  version = "0.0.36";
+  pname = "dazel";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "10likhnbz5bg4bmlk8rzra9a2gyh0s7afj3gy7kgyvnlqkrvp5kv";
+  };
+
+  meta = with stdenv.lib; {
+    homepage = https://github.com/nadirizr/dazel;
+    description = "Run Google's bazel inside a docker container via a seamless proxy.";
+    license = licenses.mit;
+    maintainers = with maintainers; [
+      q3k
+    ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c94c2999c177..1154025eabe7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -750,6 +750,8 @@ in
 
   cue = callPackage ../development/tools/cue { };
 
+  dazel = python36Packages.callPackage ../development/tools/dazel { };
+
   deskew = callPackage ../applications/graphics/deskew { };
 
   detect-secrets = python3Packages.callPackage ../development/tools/detect-secrets { };
