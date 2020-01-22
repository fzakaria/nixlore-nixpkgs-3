From: "Marek Mahut" <marek.mahut@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] safety: init at 1.8.5
Date: Wed, 22 Jan 2020 09:38:10 +0000
Message-ID: <78258.patch.9c7b545b27c3@nixpkgs.nixlore.dev>
In-Reply-To: <78258@nixpkgs.nixlore.dev>
References: <78258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78258/commits/9c7b545b27c3b52070b8f3ef442ea3aaf7d93379
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/safety/default.nix | 29 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/tools/security/safety/default.nix

diff --git a/pkgs/tools/security/safety/default.nix b/pkgs/tools/security/safety/default.nix
new file mode 100644
index 000000000000..10c696c2c044
--- /dev/null
+++ b/pkgs/tools/security/safety/default.nix
@@ -0,0 +1,29 @@
+{ stdenv, python3Packages }:
+
+python3Packages.buildPythonApplication rec {
+  pname = "safety";
+  version = "1.8.5";
+
+  src = python3Packages.fetchPypi {
+    inherit pname version;
+    sha256 = "0y6b4j7wa52xh9q5f8qibc4azgsv801p977a902k6j1nmgzz6nah";
+  };
+
+  # Inpure tests, as they require internet connection
+  doCheck = false;
+
+  propagatedBuildInputs = with python3Packages; [
+    dparse
+    requests
+    click
+    pyyaml
+    setuptools
+  ];
+
+  meta = with stdenv.lib; {
+    description = "Safety checks your installed dependencies for known security vulnerabilities";
+    homepage = "https://pyup.io/safety/";
+    license = licenses.gpl3;
+    maintainers = [ maintainers.mmahut ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b0f055a3d916..25aeb88526a5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6236,6 +6236,8 @@ in
 
   safeeyes = callPackage ../applications/misc/safeeyes { };
 
+  safety = callPackage ../tools/security/safety { };
+
   sahel-fonts = callPackage ../data/fonts/sahel-fonts { };
 
   saldl = callPackage ../tools/networking/saldl { };
