From: "Gregory Pfeil" <greg@technomadic.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Move flootty from python-modules.
Date: Fri, 12 Jan 2018 17:33:39 +0000
Message-ID: <33793.patch.d40d41ef51cb@nixpkgs.nixlore.dev>
In-Reply-To: <33793@nixpkgs.nixlore.dev>
References: <33793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33793/commits/d40d41ef51cbe82bf98e4d309374706002f50385
X-GitHub-Login: sellout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/flootty/default.nix        | 19 ---------------
 pkgs/development/tools/flootty/default.nix    | 23 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +-
 pkgs/top-level/python-packages.nix            |  2 --
 4 files changed, 24 insertions(+), 22 deletions(-)
 delete mode 100644 pkgs/development/python-modules/flootty/default.nix
 create mode 100644 pkgs/development/tools/flootty/default.nix

diff --git a/pkgs/development/python-modules/flootty/default.nix b/pkgs/development/python-modules/flootty/default.nix
deleted file mode 100644
index 92ce520fd194..000000000000
--- a/pkgs/development/python-modules/flootty/default.nix
+++ /dev/null
@@ -1,19 +0,0 @@
-{ stdenv, buildPythonPackage, fetchPypi }:
-
-buildPythonPackage rec {
-  pname = "Flootty";
-  version = "3.2.1";
-  name = "${pname}-${version}";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "0vjwl6g1bwm6jwp9wjla663cm831zf0rc9361mvpn4imdsfz7hxs";
-  };
-
-  meta = with stdenv.lib; {
-    description = "A collaborative terminal. In practice, it's similar to a shared screen or tmux session";
-    homepage = "https://floobits.com/help/flootty";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ sellout ];
-  };
-}
diff --git a/pkgs/development/tools/flootty/default.nix b/pkgs/development/tools/flootty/default.nix
new file mode 100644
index 000000000000..9535ba86dd06
--- /dev/null
+++ b/pkgs/development/tools/flootty/default.nix
@@ -0,0 +1,23 @@
+{ stdenv, python }:
+
+let
+  inherit (python.pkgs) buildPythonApplication fetchPypi;
+in
+
+buildPythonApplication rec {
+  pname = "Flootty";
+  version = "3.2.1";
+  name = "${pname}-${version}";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0vjwl6g1bwm6jwp9wjla663cm831zf0rc9361mvpn4imdsfz7hxs";
+  };
+
+  meta = with stdenv.lib; {
+    description = "A collaborative terminal. In practice, it's similar to a shared screen or tmux session";
+    homepage = "https://floobits.com/help/flootty";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ sellout ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 843849319744..4d31c9bcfdf5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7444,7 +7444,7 @@ with pkgs;
 
   findbugs = callPackage ../development/tools/analysis/findbugs { };
 
-  flootty = pythonPackages.flootty;
+  flootty = callPackage ../development/tools/flootty { };
 
   flow = callPackage ../development/tools/analysis/flow {
     inherit (darwin.apple_sdk.frameworks) CoreServices;
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index eede88535740..fec2e3fd4932 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -225,8 +225,6 @@ in {
 
   diff-match-patch = callPackage ../development/python-modules/diff-match-patch { };
 
-  flootty = callPackage ../development/python-modules/flootty { };
-
   gssapi = callPackage ../development/python-modules/gssapi { };
 
   h5py = callPackage ../development/python-modules/h5py {
