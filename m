From: "Edmund Wu" <fangkazuto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] pythonPackages.fastcore: init at 0.1.15
Date: Sat, 07 Mar 2020 17:35:48 +0000
Message-ID: <81999.patch.e59cf47a937f@nixpkgs.nixlore.dev>
In-Reply-To: <81999@nixpkgs.nixlore.dev>
References: <81999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81999/commits/e59cf47a937f243cf5390777c3082c73ac632aaa
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fastai/core.nix            | 27 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/python-modules/fastai/core.nix

diff --git a/pkgs/development/python-modules/fastai/core.nix b/pkgs/development/python-modules/fastai/core.nix
new file mode 100644
index 000000000000..83ce32179feb
--- /dev/null
+++ b/pkgs/development/python-modules/fastai/core.nix
@@ -0,0 +1,27 @@
+{ stdenv, fetchFromGitHub, buildPythonPackage
+, numpy }:
+
+buildPythonPackage rec {
+  pname = "fastcore";
+  version = "0.1.15";
+
+  src = fetchFromGitHub {
+    owner = "fastai";
+    repo = pname;
+    rev = "dd36d6fb921af5fa8dc23d54701c18b831576fd6";
+    sha256 = "0pm4w47i444wfix5kmbmvrx59p19ccnmr3z7smxv75bnbrxybjf6";
+  };
+
+  propagatedBuildInputs = [
+    numpy
+  ];
+
+  dontUseSetuptoolsCheck = true;
+
+  meta = with stdenv.lib; {
+    description = "Core functionality of fastai";
+    homepage = "https://github.com/fastai/fastcore";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ eadwu ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 446f5a1055fb..383768472414 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3501,6 +3501,8 @@ in {
 
   fastimport = callPackage ../development/python-modules/fastimport { };
 
+  fastcore = callPackage ../development/python-modules/fastai/core.nix { };
+
   fastpair = callPackage ../development/python-modules/fastpair { };
 
   fastrlock = callPackage ../development/python-modules/fastrlock {};
