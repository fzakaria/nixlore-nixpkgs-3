From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildApplication
Date: Sun, 03 Jul 2016 07:55:34 +0000
Message-ID: <16672.patch.ec144c62fac4@nixpkgs.nixlore.dev>
In-Reply-To: <16672@nixpkgs.nixlore.dev>
References: <16672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16672/commits/ec144c62fac4acae6aac5701f8453f832c562e35
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/build-application.nix | 32 +++++++++++++++++++
 .../python-modules/generic/default.nix        |  7 +++-
 pkgs/top-level/all-packages.nix               |  5 +++
 3 files changed, 43 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/interpreters/python/build-application.nix

diff --git a/pkgs/development/interpreters/python/build-application.nix b/pkgs/development/interpreters/python/build-application.nix
new file mode 100644
index 000000000000..1c86e4f0d22c
--- /dev/null
+++ b/pkgs/development/interpreters/python/build-application.nix
@@ -0,0 +1,32 @@
+{stdenv}:
+
+{ package
+}:
+
+let
+  # Create Python environment with our package
+  env = package.python.withPackages ( ps: with ps; [ package ]);
+
+in stdenv.mkDerivation rec {
+  name = package.name;
+
+  unpackPhase = "true";
+
+  propagatedBuildInputs = [ env ];
+
+  # Create symbolic links to the scripts provided our package
+  # However, we link to wrapped symbolic links in our environment
+  installPhase = ''
+    mkdir -p "$out/bin"
+    if [ -d ${package}/bin ]; then
+      for prg in ${package}/bin/*; do
+        if [ -f "$prg" ]; then
+          echo ${env}/bin/$(basename $prg)
+          ln -t $out/bin -s ${env}/bin/$(basename $prg)
+        fi
+      done
+    fi
+  '';
+}
+
+
diff --git a/pkgs/development/python-modules/generic/default.nix b/pkgs/development/python-modules/generic/default.nix
index 38d74e082445..82f9367669f7 100644
--- a/pkgs/development/python-modules/generic/default.nix
+++ b/pkgs/development/python-modules/generic/default.nix
@@ -129,6 +129,11 @@ python.stdenv.mkDerivation (builtins.removeAttrs attrs ["disabled" "doCheck"] //
   # Python packages don't have a checkPhase, only an installCheckPhase
   doCheck = false;
 
+  passthru = {
+      name = name;
+      python = python;
+  };
+
   installPhase = attrs.installPhase or ''
     runHook preInstall
 
@@ -143,7 +148,7 @@ python.stdenv.mkDerivation (builtins.removeAttrs attrs ["disabled" "doCheck"] //
   '';
 
   postFixup = attrs.postFixup or ''
-    wrapPythonPrograms
+#wrapPythonPrograms
   '' + lib.optionalString catchConflicts ''
     # check if we have two packages with the same name in closure and fail
     # this shouldn't happen, something went wrong with dependencies specs
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0606ceef866a..1931edb6971a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5764,6 +5764,11 @@ in
   python2Packages = python27Packages;
   python3Packages = python35Packages;
 
+  buildApplication = callPackage ../development/interpreters/python/build-application.nix {};
+
+  tox = buildApplication { package = pythonPackages.tox; };
+  ipython = buildApplication { package = pythonPackages.ipython; };
+
   python26 = callPackage ../development/interpreters/python/2.6 {
     db = db47;
     self = python26;
