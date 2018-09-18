From: "Sarah Brofeldt" <sbrofeldt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackages.python-dotenv: init at 0.9.1
Date: Tue, 18 Sep 2018 14:23:14 +0000
Message-ID: <46836.patch.9b352f552704@nixpkgs.nixlore.dev>
In-Reply-To: <46836@nixpkgs.nixlore.dev>
References: <46836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46836/commits/9b352f552704b020b44ef308baeefc04dd509632
X-GitHub-Login: ivanovsaleksejs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-dotenv/default.nix  | 29 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/python-modules/python-dotenv/default.nix

diff --git a/pkgs/development/python-modules/python-dotenv/default.nix b/pkgs/development/python-modules/python-dotenv/default.nix
new file mode 100644
index 000000000000..35795c81574a
--- /dev/null
+++ b/pkgs/development/python-modules/python-dotenv/default.nix
@@ -0,0 +1,29 @@
+{ stdenv, fetchFromGitHub, buildPythonPackage, pythonPackages }:
+
+buildPythonPackage rec {
+  pname = "python-dotenv";
+  version = "0.9.1";
+
+  src = fetchFromGitHub {
+    owner = "theskumar";
+    repo = "python-dotenv";
+    rev = "v${version}";
+    sha256 = "1jr0dd8996mx6g359fv4wbcafi2mpvsjjcxqkab5whfd54q9nfpf";
+  };
+
+  propagatedBuildInputs = with pythonPackages; [ click ];
+
+  checkInputs = with pythonPackages; [
+    ipython
+    pytest
+    sh
+  ];
+
+  meta = with stdenv.lib; {
+    homepage = https://github.com/theskumar/python-dotenv;
+    description = "Reads the key,value pair from .env file and adds them to environment variable";
+    platforms = platforms.all;
+    license = licenses.bsd3;
+    maintainers = [];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2e40e1e56e34..63e254da93af 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -583,6 +583,8 @@ in {
 
   asgiref = callPackage ../development/python-modules/asgiref { };
 
+  python-dotenv = callPackage ../development/python-modules/python-dotenv {};
+
   python-editor = callPackage ../development/python-modules/python-editor { };
 
   python-gnupg = callPackage ../development/python-modules/python-gnupg {};
