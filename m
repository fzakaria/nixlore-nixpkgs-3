From: "Edmund Wu" <fangkazuto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] fastai2: init at 2020-03-01
Date: Sat, 07 Mar 2020 17:35:52 +0000
Message-ID: <81999.patch.ac8ce18a8b59@nixpkgs.nixlore.dev>
In-Reply-To: <81999@nixpkgs.nixlore.dev>
References: <81999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81999/commits/ac8ce18a8b5948bf255099cacd2a9986f4c74426
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fastai/2.nix | 29 ++++++++++++++++++++
 pkgs/top-level/python-packages.nix           |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/python-modules/fastai/2.nix

diff --git a/pkgs/development/python-modules/fastai/2.nix b/pkgs/development/python-modules/fastai/2.nix
new file mode 100644
index 000000000000..bdb3b1749c3c
--- /dev/null
+++ b/pkgs/development/python-modules/fastai/2.nix
@@ -0,0 +1,29 @@
+{ stdenv, fetchFromGitHub, buildPythonPackage
+, fastcore, pytorch, torchvision, matplotlib, pandas, requests, pyyaml
+, fastprogress, pillow, scikitlearn, scipy, spacy }:
+
+buildPythonPackage rec {
+  pname = "fastai2";
+  version = "2020-03-01";
+
+  src = fetchFromGitHub {
+    owner = "fastai";
+    repo = "fastai2";
+    rev = "a76f0ce4fbd9ff3ebe4038c9fa4863308e0f6a0a";
+    sha256 = "1a4sigw2vf53ifdg9z2v6cc30lvbk426kd06qj0740svkgwlsahi";
+  };
+
+  propagatedBuildInputs = [
+    fastcore pytorch torchvision matplotlib pandas requests pyyaml fastprogress
+    pillow scikitlearn scipy spacy
+  ];
+
+  dontUseSetuptoolsCheck = true;
+
+  meta = with stdenv.lib; {
+    description = "The fastai deep learning library";
+    homepage = "https://github.com/fastai/fastai";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ eadwu ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 399216b65563..d1b57494cec4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3503,6 +3503,8 @@ in {
 
   fastai = callPackage ../development/python-modules/fastai { };
 
+  fastai2 = callPackage ../development/python-modules/fastai/2.nix { };
+
   fastcore = callPackage ../development/python-modules/fastai/core.nix { };
 
   fastpair = callPackage ../development/python-modules/fastpair { };
