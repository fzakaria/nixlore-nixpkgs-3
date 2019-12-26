From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocamlPackages.cpu: setcore 1.0.1 -> cpu 2.0.0
Date: Thu, 26 Dec 2019 22:33:53 +0000
Message-ID: <76559.patch.f1958523e313@nixpkgs.nixlore.dev>
In-Reply-To: <76559@nixpkgs.nixlore.dev>
References: <76559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76559/commits/f1958523e313174e25345c69b2f127b086ffafd1
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/ocaml-modules/cpu/default.nix | 29 +++++++++++++++++++
 .../ocaml-modules/setcore/default.nix         | 29 -------------------
 pkgs/top-level/ocaml-packages.nix             |  4 +--
 3 files changed, 31 insertions(+), 31 deletions(-)
 create mode 100644 pkgs/development/ocaml-modules/cpu/default.nix
 delete mode 100644 pkgs/development/ocaml-modules/setcore/default.nix

diff --git a/pkgs/development/ocaml-modules/cpu/default.nix b/pkgs/development/ocaml-modules/cpu/default.nix
new file mode 100644
index 000000000000..716e40e16e9f
--- /dev/null
+++ b/pkgs/development/ocaml-modules/cpu/default.nix
@@ -0,0 +1,29 @@
+{ stdenv, buildDunePackage, fetchFromGitHub, autoconf }:
+
+buildDunePackage rec {
+  pname = "cpu";
+  version = "2.0.0";
+
+  src = fetchFromGitHub {
+    owner = "UnixJunkie";
+    repo   = pname;
+    rev    = "v${version}";
+    sha256 = "1vir6gh1bhvxgj2fcn69c38yhw3jgk7dyikmw789m5ld2csnyjiv";
+  };
+
+  preConfigure = ''
+    autoconf
+    autoheader
+  '';
+
+  buildInputs = [ autoconf ];
+
+  hardeningDisable = stdenv.lib.optional stdenv.isDarwin "strictoverflow";
+
+  meta = with stdenv.lib; {
+    inherit (src.meta) homepage;
+    description = "Core pinning library";
+    maintainers = [ maintainers.bcdarwin ];
+    license = licenses.lgpl2;
+  };
+}
diff --git a/pkgs/development/ocaml-modules/setcore/default.nix b/pkgs/development/ocaml-modules/setcore/default.nix
deleted file mode 100644
index c2fd9aab3ba2..000000000000
--- a/pkgs/development/ocaml-modules/setcore/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ stdenv, buildDunePackage, fetchFromGitHub, autoconf }:
-
-buildDunePackage rec {
-  pname = "setcore";
-  version = "1.0.1";
-
-  src = fetchFromGitHub {
-    owner = "UnixJunkie";
-    repo   = pname;
-    rev    = "v${version}";
-    sha256 = "1yn660gxk2ccp7lbdq9v6pjz1c3pm08s9dl9k9l5492ld6bx8fxc";
-  };
-
-  preConfigure = ''
-    autoconf
-    autoheader
-  '';
-
-  buildInputs = [ autoconf ];
-
-  hardeningDisable = stdenv.lib.optional stdenv.isDarwin "strictoverflow";
-
-  meta = with stdenv.lib; {
-    inherit (src.meta) homepage;
-    description = "Generalized map/reduce for multicore computing";
-    maintainers = [ maintainers.bcdarwin ];
-    license = licenses.lgpl2;
-  };
-}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 475119e37f0d..20bf3e89f2de 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -191,6 +191,8 @@ let
 
     cppo = callPackage ../development/tools/ocaml/cppo { };
 
+    cpu = callPackage ../development/ocaml-modules/cpu { };
+
     cpuid = callPackage ../development/ocaml-modules/cpuid { };
 
     crunch = callPackage ../development/tools/ocaml/crunch { };
@@ -831,8 +833,6 @@ let
 
     sedlex = callPackage ../development/ocaml-modules/sedlex { };
 
-    setcore = callPackage ../development/ocaml-modules/setcore { };
-
     sodium = callPackage ../development/ocaml-modules/sodium { };
 
     spelll = callPackage ../development/ocaml-modules/spelll { };
