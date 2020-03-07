From: "Edmund Wu" <fangkazuto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] pythonPackages.fastprogress: init at 0.2.2
Date: Sat, 07 Mar 2020 17:35:49 +0000
Message-ID: <81999.patch.91db2cde9f31@nixpkgs.nixlore.dev>
In-Reply-To: <81999@nixpkgs.nixlore.dev>
References: <81999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81999/commits/91db2cde9f3127c4beb82bf7267494bd9b6d0f91
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fastai/progress.nix        | 27 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/python-modules/fastai/progress.nix

diff --git a/pkgs/development/python-modules/fastai/progress.nix b/pkgs/development/python-modules/fastai/progress.nix
new file mode 100644
index 000000000000..3079f5473529
--- /dev/null
+++ b/pkgs/development/python-modules/fastai/progress.nix
@@ -0,0 +1,27 @@
+{ stdenv, fetchFromGitHub, buildPythonPackage
+, packaging }:
+
+buildPythonPackage rec {
+  pname = "fastprogress";
+  version = "0.2.2";
+
+  src = fetchFromGitHub {
+    owner = "fastai";
+    repo = pname;
+    rev = "90e3ed8f950a9a170f1141f2b40e8694736eff34";
+    sha256 = "17p67280lrwc534xdynbafbzixm8rxbh5ncqr8rzvyb9px7vqc1j";
+  };
+
+  propagatedBuildInputs = [
+    packaging
+  ];
+
+  dontUseSetuptoolsCheck = true;
+
+  meta = with stdenv.lib; {
+    description = "Simple and flexible progress bar for Jupyter Notebook and console";
+    homepage = "https://github.com/fastai/fastprogress";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ eadwu ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 383768472414..37c687cf22e9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3505,6 +3505,8 @@ in {
 
   fastpair = callPackage ../development/python-modules/fastpair { };
 
+  fastprogress = callPackage ../development/python-modules/fastai/progress.nix { };
+
   fastrlock = callPackage ../development/python-modules/fastrlock {};
 
   feedgen = callPackage ../development/python-modules/feedgen { };
