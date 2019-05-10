From: "tbenst" <lensman@tylerbenster.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] deeplabcut: init at 2.1.6.4
Date: Fri, 10 May 2019 21:21:53 +0000
Message-ID: <61253.patch.2672fb315ff1@nixpkgs.nixlore.dev>
In-Reply-To: <61253@nixpkgs.nixlore.dev>
References: <61253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61253/commits/2672fb315ff1c7b40b366532a51ac807d88b7619
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../machine-learning/deeplabcut/default.nix   | 56 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/applications/science/machine-learning/deeplabcut/default.nix

diff --git a/pkgs/applications/science/machine-learning/deeplabcut/default.nix b/pkgs/applications/science/machine-learning/deeplabcut/default.nix
new file mode 100644
index 000000000000..e156000dbe92
--- /dev/null
+++ b/pkgs/applications/science/machine-learning/deeplabcut/default.nix
@@ -0,0 +1,56 @@
+{ lib, writeText
+, wrapGAppsHook
+, gtk3
+, opencv3
+, python37
+, mkl
+ }:
+
+let
+  pythonOverrides = python-self: python-super: {
+    # WARNING: openblas does not work
+    # https://github.com/AlexEMG/DeepLabCut/issues/637#issuecomment-606893058
+
+    # imgaug test stalls...
+    imgaug = python-super.imgaug.overrideAttrs (old:{
+      doInstallCheck = false;
+    });
+
+    opencv3 = python-super.toPythonModule (opencv3.override {
+      enablePython = true;
+      enableFfmpeg = true;
+      pythonPackages = python-self;
+    });
+  };
+
+  python = python37.override {
+    packageOverrides = pythonOverrides;
+  };
+  py = python.pkgs;
+in
+py.toPythonApplication
+  (py.deeplabcut.overridePythonAttrs(old: rec {
+  pname = "deeplabcut-gui";
+
+  script = writeText "deeplabcut"
+    ''
+      #!/usr/bin/env python
+      import deeplabcut
+      deeplabcut.launch_dlc()
+    '';
+
+  postInstall = ''
+    ${old.postInstall}
+    mkdir -p $out/bin
+    cp ${script} $out/bin/deeplabcut
+    chmod +x $out/bin/deeplabcut
+  '';
+
+  buildInputs = [
+    gtk3
+  ];
+
+  nativeBuildInputs = old.nativeBuildInputs ++ [
+    wrapGAppsHook
+  ];
+}))
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 01914f2e972b..1323a559d5f0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24650,6 +24650,8 @@ in
 
   dcm2niix = callPackage ../applications/science/biology/dcm2niix { };
 
+  deeplabcut = callPackage ../applications/science/machine-learning/deeplabcut { };
+
   deeptools = callPackage ../applications/science/biology/deeptools { python = python3; };
 
   delly = callPackage ../applications/science/biology/delly { };
