From: "Edmund Wu" <fangkazuto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] python3Packages.fastscript: init at 0.1.4
Date: Sat, 07 Mar 2020 17:35:50 +0000
Message-ID: <81999.patch.9c8644ad0847@nixpkgs.nixlore.dev>
In-Reply-To: <81999@nixpkgs.nixlore.dev>
References: <81999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81999/commits/9c8644ad0847d21aaac5a963ceb0ab05ed75cda9
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fastai/script.nix          | 23 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/python-modules/fastai/script.nix

diff --git a/pkgs/development/python-modules/fastai/script.nix b/pkgs/development/python-modules/fastai/script.nix
new file mode 100644
index 000000000000..34035578f55d
--- /dev/null
+++ b/pkgs/development/python-modules/fastai/script.nix
@@ -0,0 +1,23 @@
+{ lib, fetchPypi, buildPythonPackage, isPy3k }:
+
+buildPythonPackage rec {
+  pname = "fastscript";
+  version = "0.1.4";
+  disabled = !isPy3k;
+
+  format = "wheel";
+
+  src = fetchPypi {
+    inherit pname version format;
+    sha256 = "18scdyr4s7nby2vdnsmw7izyzbqw56sqrx57d0arhqvrh8xx35f4";
+
+    python = "py3";
+  };
+
+  meta = with lib; {
+    description = "A fast way to turn your python function into a script ";
+    homepage = "https://fastscript.fast.ai";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ eadwu ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 37c687cf22e9..d97e0e975457 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3509,6 +3509,8 @@ in {
 
   fastrlock = callPackage ../development/python-modules/fastrlock {};
 
+  fastscript = callPackage ../development/python-modules/fastai/script.nix {};
+
   feedgen = callPackage ../development/python-modules/feedgen { };
 
   feedgenerator = callPackage ../development/python-modules/feedgenerator {
