From: "Felix Weilbach" <felix.weilbach@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cask: init at 0.8.4
Date: Sun, 31 Mar 2019 21:40:53 +0000
Message-ID: <58635.patch.a9e46c8cba6a@nixpkgs.nixlore.dev>
In-Reply-To: <58635@nixpkgs.nixlore.dev>
References: <58635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58635/commits/a9e46c8cba6a3bb015864c1e2902968401e45f73
X-GitHub-Login: FlexW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix         |  5 +++
 pkgs/development/tools/cask/default.nix | 43 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 ++
 3 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/tools/cask/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index ca6233827fdf..c6f00dd1adc2 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1613,6 +1613,11 @@
     github = "FireyFly";
     name = "Jonas Höglund";
   };
+  flexw = {
+    email = "felix.weilbach@t-online.de";
+    github = "FlexW";
+    name = "Felix Weilbach";
+  };
   flokli = {
     email = "flokli@flokli.de";
     github = "flokli";
diff --git a/pkgs/development/tools/cask/default.nix b/pkgs/development/tools/cask/default.nix
new file mode 100644
index 000000000000..0960ced99bc8
--- /dev/null
+++ b/pkgs/development/tools/cask/default.nix
@@ -0,0 +1,43 @@
+{ stdenv, fetchurl, emacs, python }:
+
+stdenv.mkDerivation rec {
+  name = "cask-${version}";
+  version = "0.8.4";
+
+  src = fetchurl {
+    url = "https://github.com/cask/cask/archive/v${version}.tar.gz";
+    sha256 = "02f8bb20b33b23fb11e7d2a1d282519dfdb8b3090b9672448b8c2c2cacd3e478";
+  };
+
+  doCheck = true;
+
+  dontBuild = true;
+
+  installPhase = ''
+    mkdir -p $out/bin
+    mkdir -p $out/templates
+    install -Dm644 *.el $out/
+    install -Dm755 bin/cask $out/bin
+    install -Dm644 templates/* $out/templates/
+    touch $out/.no-upgrade
+    mkdir -p $out/usr/share/emacs/site-lisp/cask
+    ln -s cask{,-bootstrap}.el $out/usr/share/emacs/site-lisp/cask/
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Project management for Emacs";
+    longDescription = ''
+      Cask is a project management tool for Emacs that helps automate the
+      package development cycle; development, dependencies, testing, building,
+      packaging and more.
+      Cask can also be used to manage dependencies for your local Emacs configuration.
+    '';
+
+    homepage = https://cask.readthedocs.io/en/latest/index.html;
+    license = licenses.gpl3Plus;
+    platforms = platforms.linux;
+    maintainers = [ maintainers.flexw ];
+  };
+
+  nativeBuildInputs = [ emacs python ];
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 70183fbf0f1f..a4becc424a68 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8591,6 +8591,8 @@ in
 
   cadre = callPackage ../development/tools/cadre { };
 
+  cask = callPackage ../development/tools/cask { };
+
   casperjs = callPackage ../development/tools/casperjs {
     inherit (texFunctions) fontsConf;
   };
