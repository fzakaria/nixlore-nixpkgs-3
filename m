From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python3Packages.jax: 0.12.0.1 -> 0.12.2
Date: Wed, 18 Nov 2026 14:23:45 +0000
Message-ID: <589937.patch.3e6624348f09@nixpkgs.nixlore.dev>
In-Reply-To: <589937@nixpkgs.nixlore.dev>
References: <589937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589937/commits/3e6624348f09381bcca866a3b7e84f3b5fa938b0
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261118142345.wAk8ag02qhnDhx8W1LMWmLRSRUb05KPPTLkGsHer6EY@z>

Diff: https://github.com/jax-ml/jax/compare/jax-v0.12.0.1...jax-v0.12.2

Changelog: https://docs.jax.dev/en/latest/changelog.html

Assisted-by: OpenCode (mistral-5-flash)
---
 .../python-modules/flax/default.nix           |  5 +++++
 .../jax-cuda12-pjrt/default.nix               |  4 ++--
 .../jax-cuda12-plugin/default.nix             | 12 +++++-----
 .../jax-cuda13-pjrt/default.nix               |  4 ++--
 .../jax-cuda13-plugin/default.nix             | 12 +++++-----
 .../python-modules/jax/default.nix            |  8 +++----
 .../development/python-modules/jaxlib/bin.nix | 22 +++++++++----------
 7 files changed, 35 insertions(+), 32 deletions(-)

diff --git a/pkgs/development/python-modules/flax/default.nix b/pkgs/development/python-modules/flax/default.nix
index 88d7fdcfcb1b..6ebc808eca12 100644
--- a/pkgs/development/python-modules/flax/default.nix
+++ b/pkgs/development/python-modules/flax/default.nix
@@ -80,6 +80,11 @@ buildPythonPackage (finalAttrs: {
     tensorflow
   ];
 
+  pytestFlags = [
+    # orbax-checkpoint still uses the deprecated jax.sharding.SingleDeviceSharding (jax>=0.12.1)
+    "-Wignore:jax.sharding.SingleDeviceSharding is deprecated:DeprecationWarning"
+  ];
+
   disabledTestPaths = [
     # Docs test, needs extra deps + we're not interested in it.
     "docs/_ext/codediff_test.py"
diff --git a/pkgs/development/python-modules/jax-cuda12-pjrt/default.nix b/pkgs/development/python-modules/jax-cuda12-pjrt/default.nix
index 7877d90afe5c..757454009240 100644
--- a/pkgs/development/python-modules/jax-cuda12-pjrt/default.nix
+++ b/pkgs/development/python-modules/jax-cuda12-pjrt/default.nix
@@ -17,11 +17,11 @@ let
   platforms = {
     x86_64-linux = {
       name = "manylinux_2_27_x86_64";
-      hash = "sha256-XsKOBhmNCUAxw3WQtOp1OujN5IeatLYLr0Dw3/tnMoY=";
+      hash = "sha256-4Ul0zMsVfDuMDrfChtOc0Zml8ptGwVPSsxUFYgpJQao=";
     };
     aarch64-linux = {
       name = "manylinux_2_27_aarch64";
-      hash = "sha256-5qpsWMVCDBvaItsxovbFwdCmbLcB7rcx/q5E/vGXcXw=";
+      hash = "sha256-+01E13Gx6uafnYlpQ7+WDyZnA5UMl1q/1H6iAAirfBU=";
     };
   };
   currentPlatform = platforms.${stdenv.hostPlatform.system};
diff --git a/pkgs/development/python-modules/jax-cuda12-plugin/default.nix b/pkgs/development/python-modules/jax-cuda12-plugin/default.nix
index 55411b28ca42..f5d16fb8e730 100644
--- a/pkgs/development/python-modules/jax-cuda12-plugin/default.nix
+++ b/pkgs/development/python-modules/jax-cuda12-plugin/default.nix
@@ -19,17 +19,17 @@ let
     x86_64-linux = {
       name = "manylinux_2_27_x86_64";
       hashes = {
-        cp312 = "sha256-YdxnqDQa1qC7WWMTB5FFga0WBV9sVjWit+V9//t35GY=";
-        cp313 = "sha256-Vn3g7Q5wiq6vmIULqGmxVtkbIBRRlosGvu/DMdpJMp8=";
-        cp314 = "sha256-29SW/86v1w3lRyZciw/vbjsJU/WbQKYr3qJMZxUm4Qk=";
+        cp312 = "sha256-HEV7S9OAiUiZt51BkQjTcg+mizJogC+94rJw0w+zjlg=";
+        cp313 = "sha256-sLCov3+ouZ8Yv6HAEOCiGy7ix05roCwu0f1tsN5zXV8=";
+        cp314 = "sha256-r8V+IKlCIDV89A9jgia4GI3lTCoBHkCNJpYQT6vXxJw=";
       };
     };
     aarch64-linux = {
       name = "manylinux_2_27_aarch64";
       hashes = {
-        cp312 = "sha256-qIHb70FjEPUC6sY3ZU+and5/5LMZ3lehg4dfiG3WKsc=";
-        cp313 = "sha256-4pwRBYRMHaWajYHApfF9lNKFJIF7QOHJITwEUAbZThc=";
-        cp314 = "sha256-5q/fhhyOuwAiYWYAXD2VaO4GM0npGnR+1gCyxEBb1Sc=";
+        cp312 = "sha256-9nEMxJUN0ieJ9Eh8EybDsgmOfOAaoL5XsBLMjCfklTM=";
+        cp313 = "sha256-neRsjl3dobB7HcCGGOSoDwQj2twSFuo66P4GLAa4+UY=";
+        cp314 = "sha256-DxVVaOiXqDzKLmFLL/EsnH0pOgyEf8nAW5nbiISOFIw=";
       };
     };
   };
diff --git a/pkgs/development/python-modules/jax-cuda13-pjrt/default.nix b/pkgs/development/python-modules/jax-cuda13-pjrt/default.nix
index 1ec23dff40de..56178a715316 100644
--- a/pkgs/development/python-modules/jax-cuda13-pjrt/default.nix
+++ b/pkgs/development/python-modules/jax-cuda13-pjrt/default.nix
@@ -17,11 +17,11 @@ let
   platforms = {
     x86_64-linux = {
       name = "manylinux_2_27_x86_64";
-      hash = "sha256-WJm7YXftqG6lMq+5omeU8r3QSWb2oB+QKCZrFsK2z5A=";
+      hash = "sha256-3M0hhJo88md5+LUHf7QuCCE/zYRhkeNJ2jzkAN4Y3Bo=";
     };
     aarch64-linux = {
       name = "manylinux_2_27_aarch64";
-      hash = "sha256-QHWNBC34wGmRtqGoAWtW6c77HtTGd8BiElw+txw9q5c=";
+      hash = "sha256-QgeQA4Q4kQb69B5TkrlB26JWFSZJvL/1g8FZZIJM5pI=";
     };
   };
   currentPlatform = platforms.${stdenv.hostPlatform.system};
diff --git a/pkgs/development/python-modules/jax-cuda13-plugin/default.nix b/pkgs/development/python-modules/jax-cuda13-plugin/default.nix
index 742c9b5461c3..fd6d54fa6f05 100644
--- a/pkgs/development/python-modules/jax-cuda13-plugin/default.nix
+++ b/pkgs/development/python-modules/jax-cuda13-plugin/default.nix
@@ -19,17 +19,17 @@ let
     x86_64-linux = {
       name = "manylinux_2_27_x86_64";
       hashes = {
-        cp312 = "sha256-YCj68XnnqnzGQQDtPHx7GxE0b1qgXV6eM+j+YMUon6E=";
-        cp313 = "sha256-SBcsMa7srjEhwFYbVNm4otDHVUk1l5jc7/PluevPdN8=";
-        cp314 = "sha256-FrfbYs0i21END/Uv268dOxSQic/2oZPRldkinY6xQ3k=";
+        cp312 = "sha256-RNxmkDnnIxNQgXQnTCB0V/eT+DkMS1evOtoMvYtJyQ8=";
+        cp313 = "sha256-iAUIDGhHJQqhC1rOQuGSGEZZLq+M19GhmN3zciL1JV8=";
+        cp314 = "sha256-aNBK7Z06NRH+k7O27/FQ+Ho2DYfGzsTYrr2NAR4+wZ8=";
       };
     };
     aarch64-linux = {
       name = "manylinux_2_27_aarch64";
       hashes = {
-        cp312 = "sha256-CH8TMc1asn3NQwO61xKe+vfx3u2DDVZLjQXX7+yUbWE=";
-        cp313 = "sha256-hGeGn/1kvpd7DzwiuY/B+NYBl3Z8ZI9qLHv7/1ZIlK4=";
-        cp314 = "sha256-in5K+eDFVwsue9VCOva2hm26pxndlR0kF7lIBvfJFCs=";
+        cp312 = "sha256-XbEB9lAhlfgW8Fx9n049d5zEFURRwmpBwFL3IWOF/0Y=";
+        cp313 = "sha256-udeSh4KEEGmsVhlRni45aJ8VXckh2CiyyMO2VVt0FnQ=";
+        cp314 = "sha256-WXMU2YkjrXHS0KF8aOB7hCV6IutXbwJvNmnoRRXTUDE=";
       };
     };
   };
diff --git a/pkgs/development/python-modules/jax/default.nix b/pkgs/development/python-modules/jax/default.nix
index becd13aa22db..0d11321f7cfb 100644
--- a/pkgs/development/python-modules/jax/default.nix
+++ b/pkgs/development/python-modules/jax/default.nix
@@ -17,7 +17,6 @@
   ml-dtypes,
   numpy,
   opt-einsum,
-  scipy,
 
   # optional-dependencies
   jax-cuda12-plugin,
@@ -31,6 +30,7 @@
   matplotlib,
   pytestCheckHook,
   pytest-xdist,
+  scipy,
 
   # passthru
   callPackage,
@@ -44,7 +44,7 @@ let
 in
 buildPythonPackage (finalAttrs: {
   pname = "jax";
-  version = "0.12.0.1";
+  version = "0.12.2";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -52,7 +52,7 @@ buildPythonPackage (finalAttrs: {
     repo = "jax";
     # google/jax contains tags for jax and jaxlib. Only use jax tags!
     tag = "jax-v${finalAttrs.version}";
-    hash = "sha256-um7ZO79sZCVFW0Ci4igjabBXildH698V1mCKpIBUVe8=";
+    hash = "sha256-jucE64HlzSloCgvs5hJi+9a80NFsqTezq9CJ44v8Afs=";
   };
 
   build-system = [ setuptools ];
@@ -66,7 +66,6 @@ buildPythonPackage (finalAttrs: {
     ml-dtypes
     numpy
     opt-einsum
-    scipy
   ]
   ++ lib.optionals cudaSupport finalAttrs.passthru.optional-dependencies.cuda;
 
@@ -98,6 +97,7 @@ buildPythonPackage (finalAttrs: {
     matplotlib
     pytestCheckHook
     pytest-xdist
+    scipy
   ];
 
   pytestFlags = [
diff --git a/pkgs/development/python-modules/jaxlib/bin.nix b/pkgs/development/python-modules/jaxlib/bin.nix
index 1eef9834745b..234087701bc9 100644
--- a/pkgs/development/python-modules/jaxlib/bin.nix
+++ b/pkgs/development/python-modules/jaxlib/bin.nix
@@ -12,12 +12,11 @@
   ml-dtypes,
   numpy,
   python,
-  scipy,
   stdenv,
 }:
 
 let
-  version = "0.12.0.1";
+  version = "0.12.2";
   inherit (python) pythonVersion;
 
   # As of 2023-06-06, google/jax upstream is no longer publishing CPU-only wheels to their GCS bucket. Instead the
@@ -47,49 +46,49 @@ let
       "3.12-x86_64-linux" = getSrcFromPypi {
         platform = "manylinux_2_27_x86_64";
         dist = "cp312";
-        hash = "sha256-eDGOmseckpcvgcdwkPVXvbSlpJghdRxu4/apxmqUiEI=";
+        hash = "sha256-ApVGMuR+oh8nPOFN7eEV9v35iRdhI2mqoMApwjxgFGg=";
       };
       "3.12-aarch64-linux" = getSrcFromPypi {
         platform = "manylinux_2_27_aarch64";
         dist = "cp312";
-        hash = "sha256-QIEiAcO81MsQS4j3H1j+xMvQwyupDlySs/qPQIGfZ3Q=";
+        hash = "sha256-Wd0b1sxad2p6w/gPk9s9lg8rw8VLJjURYhcy2ifUFQc=";
       };
       "3.12-aarch64-darwin" = getSrcFromPypi {
         platform = "macosx_11_0_arm64";
         dist = "cp312";
-        hash = "sha256-2yzIWE19DRZik+8kdbcmmIoQ9vm1qOO443EkFeVXA4A=";
+        hash = "sha256-GhpeYGLx2eKUb4U763X9BlrV110WagPjoObMiQg4WGo=";
       };
 
       "3.13-x86_64-linux" = getSrcFromPypi {
         platform = "manylinux_2_27_x86_64";
         dist = "cp313";
-        hash = "sha256-/cVpmbppC9kV9wKWEyaYSOqvhdIx7Iq8RmENO4QMGJw=";
+        hash = "sha256-knOnhf7tdqNT0h5A91FFd6CKQaAOM7TcekdB5P8pPZY=";
       };
       "3.13-aarch64-linux" = getSrcFromPypi {
         platform = "manylinux_2_27_aarch64";
         dist = "cp313";
-        hash = "sha256-yN4crTgnExFPZX9AY4PtxT7p/aRnnbTisJ0d/v4cTkU=";
+        hash = "sha256-6EWNOKavtXWYxw0NBvDuyexFygjZoZ2MBq3ELaWJzvM=";
       };
       "3.13-aarch64-darwin" = getSrcFromPypi {
         platform = "macosx_11_0_arm64";
         dist = "cp313";
-        hash = "sha256-i+FgsLhHvFcWjkMFcTdW9toNC7omcV5k+dL0bAp6a0I=";
+        hash = "sha256-lm/eO9KyjUs6giCOS1NqSNQxySb5RgvNssFuOFgowNU=";
       };
 
       "3.14-x86_64-linux" = getSrcFromPypi {
         platform = "manylinux_2_27_x86_64";
         dist = "cp314";
-        hash = "sha256-tgeadmnWJOvULRVxM5Vm5iz+ciX0taILjhZ3PqmoNXo=";
+        hash = "sha256-H6S3zL6F2fcmLw6Ww2AsQ03cPSKH6NwMWBZya2IuxrQ=";
       };
       "3.14-aarch64-linux" = getSrcFromPypi {
         platform = "manylinux_2_27_aarch64";
         dist = "cp314";
-        hash = "sha256-YJ3v+uo4jR7Z0cUQTY9gQXkfAHca3DBfcxa3QvUC/Ws=";
+        hash = "sha256-MkxCWjqL2FyOyEkz+2SPuxqR/HMTIjDO21zeHahsZc8=";
       };
       "3.14-aarch64-darwin" = getSrcFromPypi {
         platform = "macosx_11_0_arm64";
         dist = "cp314";
-        hash = "sha256-k7jaGD8CNWA8RgtTDajNbrI+p/HGrcT4KkOmA1SX1GY=";
+        hash = "sha256-XleLIlUcvzzH0Hsbc5/oOo9y6wh25h5pK05K+pKMhzg=";
       };
     };
 in
@@ -113,7 +112,6 @@ buildPythonPackage {
   dependencies = [
     ml-dtypes
     numpy
-    scipy
   ];
 
   pythonImportsCheck = [ "jaxlib" ];
