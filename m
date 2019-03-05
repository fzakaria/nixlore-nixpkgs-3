From: "Timo Kaufmann" <timokau@zoho.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python.pkgs.pplpy: init at 0.8.4
Date: Tue, 05 Mar 2019 21:03:23 +0000
Message-ID: <56911.patch.008b6036f54e@nixpkgs.nixlore.dev>
In-Reply-To: <56911@nixpkgs.nixlore.dev>
References: <56911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56911/commits/008b6036f54ed2ce0a198d61410e57564c3d876a
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a new dependency for the upcoming sage version.
---
 .../python-modules/pplpy/default.nix          | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            | 14 +++++++
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/development/python-modules/pplpy/default.nix

diff --git a/pkgs/development/python-modules/pplpy/default.nix b/pkgs/development/python-modules/pplpy/default.nix
new file mode 100644
index 000000000000..c7ad51edd383
--- /dev/null
+++ b/pkgs/development/python-modules/pplpy/default.nix
@@ -0,0 +1,42 @@
+{ lib
+, fetchPypi
+, buildPythonPackage
+, gmp
+, mpfr
+, libmpc
+, ppl
+, pari
+, cython
+, cysignals
+, gmpy2_2_1
+}:
+
+buildPythonPackage rec {
+  pname = "pplpy";
+  version = "0.8.4";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0dk8l5r3f2jbkkasddvxwvhlq35pjsiirh801lrapv8lb16r2qmr";
+  };
+
+  buildInputs = [
+    gmp
+    mpfr
+    libmpc
+    ppl
+  ];
+
+  propagatedBuildInputs = [
+    cython
+    cysignals
+    gmpy2_2_1
+  ];
+
+  meta = with lib; {
+    description = "A Python wrapper for ppl";
+    homepage = https://gitlab.com/videlec/pplpy;
+    maintainers = with maintainers; [ timokau ];
+    license = licenses.gpl3;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5acc12fe4ba9..012de862d54a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -570,6 +570,8 @@ in {
 
   poetry = callPackage ../development/python-modules/poetry { };
 
+  pplpy = callPackage ../development/python-modules/pplpy { };
+
   pprintpp = callPackage ../development/python-modules/pprintpp { };
 
   progress = callPackage ../development/python-modules/progress { };
@@ -1877,6 +1879,18 @@ in {
 
   gmpy2 = callPackage ../development/python-modules/gmpy2 { };
 
+  # alpha release, big refactor, adds cython support
+  # see https://github.com/aleaxit/gmpy/issues/146, https://github.com/aleaxit/gmpy/issues/199
+  gmpy2_2_1 = (callPackage ../development/python-modules/gmpy2 {}).overridePythonAttrs (oldAttrs: rec {
+      version = "2.1a4";
+      src = pkgs.fetchFromGitHub {
+        owner = "aleaxit";
+        repo = "gmpy";
+        rev = "gmpy2-${version}";
+        sha256 = "1wg4w4q2l7n26ksrdh4rwqmifgfm32n7x29cgdvmmbv5lmilb5hz";
+      };
+    });
+
   gmusicapi = callPackage ../development/python-modules/gmusicapi { };
 
   gnureadline = callPackage ../development/python-modules/gnureadline { };
