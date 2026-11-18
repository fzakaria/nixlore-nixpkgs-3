From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.jax: 0.12.0.1 -> 0.12.1
Date: Wed, 18 Nov 2026 14:23:45 +0000
Message-ID: <589937.patch.0d37e90a9c96@nixpkgs.nixlore.dev>
In-Reply-To: <589937@nixpkgs.nixlore.dev>
References: <589937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589937/commits/0d37e90a9c967388c839d72a35a0ceb782c4aafc
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jax-ml/jax/compare/jax-v0.12.0.1...jax-v0.12.1

Changelog: https://docs.jax.dev/en/latest/changelog.html
---
 .../python-modules/flax/default.nix           |  5 +++++
 .../jax-cuda12-pjrt/default.nix               |  4 ++--
 .../jax-cuda12-plugin/default.nix             | 12 +++++------
 .../jax-cuda13-pjrt/default.nix               |  4 ++--
 .../jax-cuda13-plugin/default.nix             | 12 +++++------
 .../python-modules/jax/default.nix            |  4 ++--
 .../development/python-modules/jaxlib/bin.nix | 20 +++++++++----------
 7 files changed, 33 insertions(+), 28 deletions(-)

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
index 7877d90afe5c..57f369a81f11 100644
--- a/pkgs/development/python-modules/jax-cuda12-pjrt/default.nix
+++ b/pkgs/development/python-modules/jax-cuda12-pjrt/default.nix
@@ -17,11 +17,11 @@ let
   platforms = {
     x86_64-linux = {
       name = "manylinux_2_27_x86_64";
-      hash = "sha256-XsKOBhmNCUAxw3WQtOp1OujN5IeatLYLr0Dw3/tnMoY=";
+      hash = "sha256-N+j4XHXf8p1WJuSjpXEk4q/bZB95ER/E5GLs9mu9E0I=";
     };
     aarch64-linux = {
       name = "manylinux_2_27_aarch64";
-      hash = "sha256-5qpsWMVCDBvaItsxovbFwdCmbLcB7rcx/q5E/vGXcXw=";
+      hash = "sha256-8ygIw2ai57q3x7CksImNrdWnr/5CQxo3Jqcr5cAOVGI=";
     };
   };
   currentPlatform = platforms.${stdenv.hostPlatform.system};
diff --git a/pkgs/development/python-modules/jax-cuda12-plugin/default.nix b/pkgs/development/python-modules/jax-cuda12-plugin/default.nix
index 55411b28ca42..4ee1a4642cf6 100644
--- a/pkgs/development/python-modules/jax-cuda12-plugin/default.nix
+++ b/pkgs/development/python-modules/jax-cuda12-plugin/default.nix
@@ -19,17 +19,17 @@ let
     x86_64-linux = {
       name = "manylinux_2_27_x86_64";
       hashes = {
-        cp312 = "sha256-YdxnqDQa1qC7WWMTB5FFga0WBV9sVjWit+V9//t35GY=";
-        cp313 = "sha256-Vn3g7Q5wiq6vmIULqGmxVtkbIBRRlosGvu/DMdpJMp8=";
-        cp314 = "sha256-29SW/86v1w3lRyZciw/vbjsJU/WbQKYr3qJMZxUm4Qk=";
+        cp312 = "sha256-AJnC2zhcApaVMak7m3deWTInzGFcvPAzNRGlMw+jS5E=";
+        cp313 = "sha256-zAmdy2ulBbb4EOcalSdJAM98ggFsO0vMZzJ7wNQOdxw=";
+        cp314 = "sha256-XohScLw9JJ8jUsScx/XMTcwxqOH7TQZgxxXdT2T5ySs=";
       };
     };
     aarch64-linux = {
       name = "manylinux_2_27_aarch64";
       hashes = {
-        cp312 = "sha256-qIHb70FjEPUC6sY3ZU+and5/5LMZ3lehg4dfiG3WKsc=";
-        cp313 = "sha256-4pwRBYRMHaWajYHApfF9lNKFJIF7QOHJITwEUAbZThc=";
-        cp314 = "sha256-5q/fhhyOuwAiYWYAXD2VaO4GM0npGnR+1gCyxEBb1Sc=";
+        cp312 = "sha256-SUyl21LGJKc8myNc63Vh5mFg7URxNXiozO1N92hmtqg=";
+        cp313 = "sha256-nwSWOvjmYVH2CeGcmHBUm2j5aj1tTVxGWgBidEi4TtM=";
+        cp314 = "sha256-8LhnY+2IJgmU5fGWbtXrKWmpNAdnXqQysSx20E5/jRQ=";
       };
     };
   };
diff --git a/pkgs/development/python-modules/jax-cuda13-pjrt/default.nix b/pkgs/development/python-modules/jax-cuda13-pjrt/default.nix
index 1ec23dff40de..a77d7ff2bb9b 100644
--- a/pkgs/development/python-modules/jax-cuda13-pjrt/default.nix
+++ b/pkgs/development/python-modules/jax-cuda13-pjrt/default.nix
@@ -17,11 +17,11 @@ let
   platforms = {
     x86_64-linux = {
       name = "manylinux_2_27_x86_64";
-      hash = "sha256-WJm7YXftqG6lMq+5omeU8r3QSWb2oB+QKCZrFsK2z5A=";
+      hash = "sha256-2Y1KYBRT8h07OF2upKVLC1tO5hAHyVsgKffbCyp/voc=";
     };
     aarch64-linux = {
       name = "manylinux_2_27_aarch64";
-      hash = "sha256-QHWNBC34wGmRtqGoAWtW6c77HtTGd8BiElw+txw9q5c=";
+      hash = "sha256-klRkMRUyLTOc9C6LZYf/47LAPCNMl+gJRqXRupqJgJU=";
     };
   };
   currentPlatform = platforms.${stdenv.hostPlatform.system};
diff --git a/pkgs/development/python-modules/jax-cuda13-plugin/default.nix b/pkgs/development/python-modules/jax-cuda13-plugin/default.nix
index 742c9b5461c3..8c486cfcfa5f 100644
--- a/pkgs/development/python-modules/jax-cuda13-plugin/default.nix
+++ b/pkgs/development/python-modules/jax-cuda13-plugin/default.nix
@@ -19,17 +19,17 @@ let
     x86_64-linux = {
       name = "manylinux_2_27_x86_64";
       hashes = {
-        cp312 = "sha256-YCj68XnnqnzGQQDtPHx7GxE0b1qgXV6eM+j+YMUon6E=";
-        cp313 = "sha256-SBcsMa7srjEhwFYbVNm4otDHVUk1l5jc7/PluevPdN8=";
-        cp314 = "sha256-FrfbYs0i21END/Uv268dOxSQic/2oZPRldkinY6xQ3k=";
+        cp312 = "sha256-g31n+CMIqfFZVZWDnTnE1P3J7H6CZSNZbnHY6bjwDCU=";
+        cp313 = "sha256-DyU87xpYJNYPljafpNFAJR2nw/pbbaACCTKWMkzpKcc=";
+        cp314 = "sha256-Ralp5GIdGiMiamChctRKIjUTyye5VzzdOeo5Lzj730M=";
       };
     };
     aarch64-linux = {
       name = "manylinux_2_27_aarch64";
       hashes = {
-        cp312 = "sha256-CH8TMc1asn3NQwO61xKe+vfx3u2DDVZLjQXX7+yUbWE=";
-        cp313 = "sha256-hGeGn/1kvpd7DzwiuY/B+NYBl3Z8ZI9qLHv7/1ZIlK4=";
-        cp314 = "sha256-in5K+eDFVwsue9VCOva2hm26pxndlR0kF7lIBvfJFCs=";
+        cp312 = "sha256-W6iUegCOL5UEODoBV3oXEt+Iki3ysDqJp4yussKna1w=";
+        cp313 = "sha256-X9X5pHcnlL8FeHJAw1ZzWjbggSx4kgFuanA9g52rj1M=";
+        cp314 = "sha256-HDyhnwJItH6+lafyaBfEyv99W3HoL7qu2/Bu+++FhrM=";
       };
     };
   };
diff --git a/pkgs/development/python-modules/jax/default.nix b/pkgs/development/python-modules/jax/default.nix
index becd13aa22db..d3859e969030 100644
--- a/pkgs/development/python-modules/jax/default.nix
+++ b/pkgs/development/python-modules/jax/default.nix
@@ -44,7 +44,7 @@ let
 in
 buildPythonPackage (finalAttrs: {
   pname = "jax";
-  version = "0.12.0.1";
+  version = "0.12.1";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -52,7 +52,7 @@ buildPythonPackage (finalAttrs: {
     repo = "jax";
     # google/jax contains tags for jax and jaxlib. Only use jax tags!
     tag = "jax-v${finalAttrs.version}";
-    hash = "sha256-um7ZO79sZCVFW0Ci4igjabBXildH698V1mCKpIBUVe8=";
+    hash = "sha256-4Esv3gR3xmuNoy0s7ch0eh3C8bsU/4oL9SQ4ksLHGlQ=";
   };
 
   build-system = [ setuptools ];
diff --git a/pkgs/development/python-modules/jaxlib/bin.nix b/pkgs/development/python-modules/jaxlib/bin.nix
index 1eef9834745b..a49873d70a92 100644
--- a/pkgs/development/python-modules/jaxlib/bin.nix
+++ b/pkgs/development/python-modules/jaxlib/bin.nix
@@ -17,7 +17,7 @@
 }:
 
 let
-  version = "0.12.0.1";
+  version = "0.12.1";
   inherit (python) pythonVersion;
 
   # As of 2023-06-06, google/jax upstream is no longer publishing CPU-only wheels to their GCS bucket. Instead the
@@ -47,49 +47,49 @@ let
       "3.12-x86_64-linux" = getSrcFromPypi {
         platform = "manylinux_2_27_x86_64";
         dist = "cp312";
-        hash = "sha256-eDGOmseckpcvgcdwkPVXvbSlpJghdRxu4/apxmqUiEI=";
+        hash = "sha256-WWqKd3KqkuMsLECWdXfD/+oAZFVE4hZqVPUCCLQAP0I=";
       };
       "3.12-aarch64-linux" = getSrcFromPypi {
         platform = "manylinux_2_27_aarch64";
         dist = "cp312";
-        hash = "sha256-QIEiAcO81MsQS4j3H1j+xMvQwyupDlySs/qPQIGfZ3Q=";
+        hash = "sha256-H/aRpLHMXPf5WP+V0h0/ANmmxEtSK4u+k6V7Ah3JJCk=";
       };
       "3.12-aarch64-darwin" = getSrcFromPypi {
         platform = "macosx_11_0_arm64";
         dist = "cp312";
-        hash = "sha256-2yzIWE19DRZik+8kdbcmmIoQ9vm1qOO443EkFeVXA4A=";
+        hash = "sha256-xaySnMUDf9sADOX8FtE6nhFIGaxNYKKFsHOk68CRuNQ=";
       };
 
       "3.13-x86_64-linux" = getSrcFromPypi {
         platform = "manylinux_2_27_x86_64";
         dist = "cp313";
-        hash = "sha256-/cVpmbppC9kV9wKWEyaYSOqvhdIx7Iq8RmENO4QMGJw=";
+        hash = "sha256-XSnF8f+WQ++DZqJM/s7bipjAutTwyH1dmkdyHG/Bk9g=";
       };
       "3.13-aarch64-linux" = getSrcFromPypi {
         platform = "manylinux_2_27_aarch64";
         dist = "cp313";
-        hash = "sha256-yN4crTgnExFPZX9AY4PtxT7p/aRnnbTisJ0d/v4cTkU=";
+        hash = "sha256-fxIKPnfGxvirUkbpIP8yYNGksEXzqbaZC69AP3hEwiE=";
       };
       "3.13-aarch64-darwin" = getSrcFromPypi {
         platform = "macosx_11_0_arm64";
         dist = "cp313";
-        hash = "sha256-i+FgsLhHvFcWjkMFcTdW9toNC7omcV5k+dL0bAp6a0I=";
+        hash = "sha256-C8UfIptoSj/pttQwQo2xbCZdQ2qHl2L9NciO8jPA6RU=";
       };
 
       "3.14-x86_64-linux" = getSrcFromPypi {
         platform = "manylinux_2_27_x86_64";
         dist = "cp314";
-        hash = "sha256-tgeadmnWJOvULRVxM5Vm5iz+ciX0taILjhZ3PqmoNXo=";
+        hash = "sha256-hQB79Nrbzf2EuVHNv+/TxBjC/yww6Tdg3IMWaEc0URI=";
       };
       "3.14-aarch64-linux" = getSrcFromPypi {
         platform = "manylinux_2_27_aarch64";
         dist = "cp314";
-        hash = "sha256-YJ3v+uo4jR7Z0cUQTY9gQXkfAHca3DBfcxa3QvUC/Ws=";
+        hash = "sha256-35/WUwOba3Qe0uq+pVya285lVY0pSwXTWQICrDZZJIs=";
       };
       "3.14-aarch64-darwin" = getSrcFromPypi {
         platform = "macosx_11_0_arm64";
         dist = "cp314";
-        hash = "sha256-k7jaGD8CNWA8RgtTDajNbrI+p/HGrcT4KkOmA1SX1GY=";
+        hash = "sha256-nw9m8GxcxK2pf6QIA63t1Gw0Pod6g7Tkzs/yLYu1ZGQ=";
       };
     };
 in
