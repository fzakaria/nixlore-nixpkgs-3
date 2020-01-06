From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.gym: freeze at 0.15.3.nix
Date: Mon, 06 Jan 2020 11:15:28 +0000
Message-ID: <77049.patch.3798a2d86e5f@nixpkgs.nixlore.dev>
In-Reply-To: <77049@nixpkgs.nixlore.dev>
References: <77049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77049/commits/3798a2d86e5f6c856c53441fe1d052c9354615cf
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to prevent accidental bumpage
---
 .../development/python-modules/gym/0.15.3.nix | 33 +++++++++++++++++++
 .../python-modules/gym/default.nix            | 33 -------------------
 pkgs/top-level/python-packages.nix            |  2 +-
 3 files changed, 34 insertions(+), 34 deletions(-)
 create mode 100644 pkgs/development/python-modules/gym/0.15.3.nix
 delete mode 100644 pkgs/development/python-modules/gym/default.nix

diff --git a/pkgs/development/python-modules/gym/0.15.3.nix b/pkgs/development/python-modules/gym/0.15.3.nix
new file mode 100644
index 000000000000..52171470c271
--- /dev/null
+++ b/pkgs/development/python-modules/gym/0.15.3.nix
@@ -0,0 +1,33 @@
+{ lib
+, buildPythonPackage, fetchPypi
+, numpy, requests, six, pyglet, scipy, cloudpickle
+}:
+
+buildPythonPackage rec {
+  pname = "gym";
+  version = "0.15.3";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "18381e13bbd1e2f206a1b88a2af4fb87affd7d06ee7955a6e5e6a79478a9adfc";
+  };
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace "pyglet>=1.2.0,<=1.3.2" "pyglet"
+  '';
+
+  propagatedBuildInputs = [
+    numpy requests six pyglet scipy cloudpickle
+  ];
+
+  # The test needs MuJoCo that is not free library.
+  doCheck = false;
+
+  meta = with lib; {
+    description = "A toolkit by OpenAI for developing and comparing your reinforcement learning agents";
+    homepage = https://gym.openai.com/;
+    license = licenses.mit;
+    maintainers = with maintainers; [ hyphon81 ];
+  };
+}
diff --git a/pkgs/development/python-modules/gym/default.nix b/pkgs/development/python-modules/gym/default.nix
deleted file mode 100644
index 52171470c271..000000000000
--- a/pkgs/development/python-modules/gym/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{ lib
-, buildPythonPackage, fetchPypi
-, numpy, requests, six, pyglet, scipy, cloudpickle
-}:
-
-buildPythonPackage rec {
-  pname = "gym";
-  version = "0.15.3";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "18381e13bbd1e2f206a1b88a2af4fb87affd7d06ee7955a6e5e6a79478a9adfc";
-  };
-
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace "pyglet>=1.2.0,<=1.3.2" "pyglet"
-  '';
-
-  propagatedBuildInputs = [
-    numpy requests six pyglet scipy cloudpickle
-  ];
-
-  # The test needs MuJoCo that is not free library.
-  doCheck = false;
-
-  meta = with lib; {
-    description = "A toolkit by OpenAI for developing and comparing your reinforcement learning agents";
-    homepage = https://gym.openai.com/;
-    license = licenses.mit;
-    maintainers = with maintainers; [ hyphon81 ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e9a896d7de93..8bd16bca8c89 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3681,7 +3681,7 @@ in {
 
   gtts-token = callPackage ../development/python-modules/gtts-token { };
 
-  gym = callPackage ../development/python-modules/gym { };
+  gym = callPackage ../development/python-modules/gym/0.15.3.nix { };
 
   gyp = callPackage ../development/python-modules/gyp { };
 
