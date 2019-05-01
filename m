From: "Alex Rice" <alexrice999@hotmail.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Init: Variant Ant gtk themes 1.3.0
Date: Wed, 01 May 2019 18:16:56 +0000
Message-ID: <60660.patch.1f8c02ce9d76@nixpkgs.nixlore.dev>
In-Reply-To: <60660@nixpkgs.nixlore.dev>
References: <60660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60660/commits/1f8c02ce9d76612d422a708d2e806980d79f0ebb
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/themes/ant-theme/ant-bloody.nix  |  8 +++++
 pkgs/data/themes/ant-theme/ant-dracula.nix |  8 +++++
 pkgs/data/themes/ant-theme/ant-nebula.nix  |  8 +++++
 pkgs/data/themes/ant-theme/ant.nix         |  8 +++++
 pkgs/data/themes/ant-theme/base.nix        | 36 ++++++++++++++++++++
 pkgs/data/themes/ant-theme/default.nix     | 39 ----------------------
 pkgs/top-level/all-packages.nix            |  8 ++++-
 7 files changed, 75 insertions(+), 40 deletions(-)
 create mode 100644 pkgs/data/themes/ant-theme/ant-bloody.nix
 create mode 100644 pkgs/data/themes/ant-theme/ant-dracula.nix
 create mode 100644 pkgs/data/themes/ant-theme/ant-nebula.nix
 create mode 100644 pkgs/data/themes/ant-theme/ant.nix
 create mode 100644 pkgs/data/themes/ant-theme/base.nix
 delete mode 100644 pkgs/data/themes/ant-theme/default.nix

diff --git a/pkgs/data/themes/ant-theme/ant-bloody.nix b/pkgs/data/themes/ant-theme/ant-bloody.nix
new file mode 100644
index 000000000000..d040d12810d1
--- /dev/null
+++ b/pkgs/data/themes/ant-theme/ant-bloody.nix
@@ -0,0 +1,8 @@
+import ./base.nix {
+  pname = "ant-bloody-theme";
+  version = "1.3.0";
+  gitName = "Ant-Bloody";
+  desc = "Bloody variant of the Ant theme";
+  sha256 = "0rrz50kmzjmqj17hvrw67pbaclwxv85i5m08s7842iky6dnn5z8s";
+  outputHash = "18slc09ydpqld999bnq6qygjnfhjnf0gxwl274jcl7bz2f4wsibz";
+}
diff --git a/pkgs/data/themes/ant-theme/ant-dracula.nix b/pkgs/data/themes/ant-theme/ant-dracula.nix
new file mode 100644
index 000000000000..c4a66243d751
--- /dev/null
+++ b/pkgs/data/themes/ant-theme/ant-dracula.nix
@@ -0,0 +1,8 @@
+import ./base.nix {
+  pname = "ant-dracula-theme";
+  version = "1.3.0";
+  gitName = "Ant-Dracula";
+  desc = "Dracula variant of the Ant theme";
+  sha256 = "00b8w69xapqy8kc7zqwlfz1xpld6hibbh35djvhcnd905gzzymkd";
+  outputHash = "180l0b7g84ixfwy672f9xr0pzlhd85ixs6xar4ada51gigryscv4";
+}
diff --git a/pkgs/data/themes/ant-theme/ant-nebula.nix b/pkgs/data/themes/ant-theme/ant-nebula.nix
new file mode 100644
index 000000000000..6bff70b5e37e
--- /dev/null
+++ b/pkgs/data/themes/ant-theme/ant-nebula.nix
@@ -0,0 +1,8 @@
+import ./base.nix {
+  pname = "ant-nebula-theme";
+  version = "1.3.0";
+  gitName = "Ant-Nebula";
+  desc = "Nebula variant of the Ant theme";
+  sha256 = "1xpgw577nmgjk547mg2vvv0gdai60srgncykm5pb1w8dnlk69jbz";
+  outputHash = "1jiqm7cx86rq9fay2sja5mrd9djifplq17r7cl44xlqlbd5j753v";
+}
diff --git a/pkgs/data/themes/ant-theme/ant.nix b/pkgs/data/themes/ant-theme/ant.nix
new file mode 100644
index 000000000000..d02ab220c38e
--- /dev/null
+++ b/pkgs/data/themes/ant-theme/ant.nix
@@ -0,0 +1,8 @@
+import ./base.nix {
+  pname = "ant-theme";
+  version = "1.3.0";
+  gitName = "Ant";
+  desc = "A flat and light theme with a modern look";
+  sha256 = "1r795v96ywzcb4dq08q2fdbmfia32g36cc512mhy41s8fb1a47dz";
+  outputHash = "1gpacrmi5y87shp39jgy78n0ca2xdpvbqfh0mgldlxx99ca9rvvy";
+}
diff --git a/pkgs/data/themes/ant-theme/base.nix b/pkgs/data/themes/ant-theme/base.nix
new file mode 100644
index 000000000000..abfd69a17e0f
--- /dev/null
+++ b/pkgs/data/themes/ant-theme/base.nix
@@ -0,0 +1,36 @@
+{ pname, version, gitName, desc, sha256, outputHash }:
+{ stdenv, fetchurl, gtk-engine-murrine }:
+stdenv.mkDerivation rec {
+  inherit pname version outputHash;
+  outputHashAlgo = "sha256";
+  outputHashMode = "recursive";
+
+  src = fetchurl {
+    url = "https://github.com/EliverLara/${gitName}/releases/download/v${version}/${gitName}.tar";
+    inherit sha256;
+  };
+
+  propagatedUserEnvPkgs = [
+    gtk-engine-murrine
+  ];
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/share/themes/${gitName}
+    cp -a * $out/share/themes/${gitName}
+    rm -r $out/share/themes/${gitName}/{Art,LICENSE,README.md,gtk-2.0/render-assets.sh}
+    runHook postInstall
+  '';
+
+  meta = with stdenv.lib; {
+    description = desc;
+    homepage = "https://github.com/EliverLara/${gitName}";
+    license = licenses.gpl3;
+    platforms = platforms.all;
+    maintainers = [
+      maintainers.pbogdan
+    ];
+  };
+}
diff --git a/pkgs/data/themes/ant-theme/default.nix b/pkgs/data/themes/ant-theme/default.nix
deleted file mode 100644
index 8ff869bc7aaa..000000000000
--- a/pkgs/data/themes/ant-theme/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{ stdenv, fetchurl, gtk-engine-murrine }:
-
-stdenv.mkDerivation rec {
-  pname = "ant-theme";
-  version = "1.3.0";
-
-  src = fetchurl {
-    url = "https://github.com/EliverLara/Ant/releases/download/v${version}/Ant.tar";
-    sha256 = "1r795v96ywzcb4dq08q2fdbmfia32g36cc512mhy41s8fb1a47dz";
-  };
-
-  propagatedUserEnvPkgs = [
-    gtk-engine-murrine
-  ];
-
-  dontBuild = true;
-
-  installPhase = ''
-    runHook preInstall
-    mkdir -p $out/share/themes/Ant
-    cp -a * $out/share/themes/Ant
-    rm -r $out/share/themes/Ant/{Art,LICENSE,README.md,gtk-2.0/render-assets.sh}
-    runHook postInstall
-  '';
-
-  outputHashAlgo = "sha256";
-  outputHashMode = "recursive";
-  outputHash = "1gpacrmi5y87shp39jgy78n0ca2xdpvbqfh0mgldlxx99ca9rvvy";
-
-  meta = with stdenv.lib; {
-    description = "A flat and light theme with a modern look";
-    homepage = https://github.com/EliverLara/Ant;
-    license = licenses.gpl3;
-    platforms = platforms.all;
-    maintainers = [
-      maintainers.pbogdan
-    ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5c60d88fd946..94e470c5626c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15849,7 +15849,13 @@ in
 
   anonymousPro = callPackage ../data/fonts/anonymous-pro { };
 
-  ant-theme = callPackage ../data/themes/ant-theme { };
+  ant-theme = callPackage ../data/themes/ant-theme/ant.nix { };
+
+  ant-bloody-theme = callPackage ../data/themes/ant-theme/ant-bloody.nix { };
+
+  ant-dracula-theme = callPackage ../data/themes/ant-theme/ant-dracula.nix { };
+
+  ant-nebula-theme = callPackage ../data/themes/ant-theme/ant-nebula.nix { };
 
   arc-icon-theme = callPackage ../data/icons/arc-icon-theme { };
 
