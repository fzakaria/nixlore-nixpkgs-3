From: "Aaron Schif" <aaronschif@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/17] Add pyenv-virtualenv and pyenv-virtualenvwrapper
Date: Fri, 11 Sep 2015 00:36:19 +0000
Message-ID: <9784.patch.ea355ff7a953@nixpkgs.nixlore.dev>
In-Reply-To: <9784@nixpkgs.nixlore.dev>
References: <9784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9784/commits/ea355ff7a953c3a3e5af84bea67d231600459d4b
X-GitHub-Login: danwwagner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python/pyenv/pyenv-virtualenv.nix         | 21 +++++++++++++++++++
 .../python/pyenv/pyenv-virtualenvwrapper.nix  | 21 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 ++++
 3 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python/pyenv/pyenv-virtualenv.nix
 create mode 100644 pkgs/development/python/pyenv/pyenv-virtualenvwrapper.nix

diff --git a/pkgs/development/python/pyenv/pyenv-virtualenv.nix b/pkgs/development/python/pyenv/pyenv-virtualenv.nix
new file mode 100644
index 000000000000..0dfc43b8e87b
--- /dev/null
+++ b/pkgs/development/python/pyenv/pyenv-virtualenv.nix
@@ -0,0 +1,21 @@
+{ stdenv, fetchurl }:
+stdenv.mkDerivation rec {
+    name = "pyenv-virtualenv-${version}";
+    version = "20150719";
+
+    src = fetchurl {
+        url = "https://github.com/yyuu/pyenv-virtualenv/archive/v${version}.tar.gz";
+        sha256 = "0dqws1x99vn6yd5ca8sblk00yb2y7snqmhvf5w7awkvbcpismyc4";
+    };
+
+    phases = "unpackPhase installPhase";
+
+    installPhase = ''
+      copy() {
+          mkdir -p $out/share/plugins/pyenv-virtualenv
+          cp -r $@ $out/share/plugins/pyenv-virtualenv
+      }
+
+      copy bin etc
+    '';
+}
diff --git a/pkgs/development/python/pyenv/pyenv-virtualenvwrapper.nix b/pkgs/development/python/pyenv/pyenv-virtualenvwrapper.nix
new file mode 100644
index 000000000000..553c1024bef9
--- /dev/null
+++ b/pkgs/development/python/pyenv/pyenv-virtualenvwrapper.nix
@@ -0,0 +1,21 @@
+{ stdenv, fetchurl }:
+stdenv.mkDerivation rec {
+    name = "pyenv-virtualenv-${version}";
+    version = "20140609";
+
+    src = fetchurl {
+        url = "https://github.com/yyuu/pyenv-virtualenvwrapper/archive/v${version}.tar.gz";
+        sha256 = "1gq3xl5k37pvyxvc1ba5s0abhkswfjx589lm523cb523jp215j61";
+    };
+
+    phases = "unpackPhase installPhase";
+
+    installPhase = ''
+      copy() {
+          mkdir -p $out/share/plugins/pyenv-virtualenvwrapper
+          cp -r $@ $out/share/plugins/pyenv-virtualenvwrapper
+      }
+
+      copy bin
+    '';
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dd99bbbf4c12..e8ca98560a54 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2769,6 +2769,10 @@ let
 
   pyenv = callPackage ../development/python/pyenv { };
 
+  pyenv-virtualenv = callPackage ../development/python/pyenv/pyenv-virtualenv.nix { };
+
+  pyenv-virtualenvwrapper = callPackage ../development/python/pyenv/pyenv-virtualenvwrapper.nix { };
+
   pystringtemplate = callPackage ../development/python-modules/stringtemplate { };
 
   pythonDBus = dbus_python;
