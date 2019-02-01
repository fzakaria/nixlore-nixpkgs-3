From: "Peter Romfeld" <peter.romfeld.hk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.bumpversion: init at 0.5.3
Date: Fri, 01 Feb 2019 05:21:50 +0000
Message-ID: <55034.patch.7676f6cccb9f@nixpkgs.nixlore.dev>
In-Reply-To: <55034@nixpkgs.nixlore.dev>
References: <55034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55034/commits/7676f6cccb9f194ae19c7b98fb402c2839a0293d
X-GitHub-Login: peterromfeldhk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bumpversion/default.nix    | 24 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/python-modules/bumpversion/default.nix

diff --git a/pkgs/development/python-modules/bumpversion/default.nix b/pkgs/development/python-modules/bumpversion/default.nix
new file mode 100644
index 000000000000..0e5fe05fe4d3
--- /dev/null
+++ b/pkgs/development/python-modules/bumpversion/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, lib, buildPythonPackage, fetchFromGitHub }:
+
+buildPythonPackage rec {
+  pname = "bumpversion";
+  version = "0.5.3";
+
+  src = fetchFromGitHub {
+    owner = "peritus";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "08zjxa9k15jrvjy7j7qbwjkggcisbx2x4yh5rva4slnjrk3qhmx8";
+  };
+
+  # checkInputs = [ pytest mock git mercurial ];
+  # stuck at `AttributeError: module 'enum' has no attribute 'IntFlag'`
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Version-bump your software with a single command";
+    homepage = https://github.com/peritus/bumpversion;
+    maintainers = with maintainers; [ peterromfeldhk ];
+    license = with licenses; [ mit ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 41fc79cc9f2f..836a36e85ac5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1064,6 +1064,8 @@ in {
 
   bumps = callPackage ../development/python-modules/bumps {};
 
+  bumpversion = callPackage ../development/python-modules/bumpversion {};
+
   cached-property = callPackage ../development/python-modules/cached-property { };
 
   caffe = pkgs.caffe.override {
