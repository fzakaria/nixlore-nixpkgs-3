From: "DerGrumpf" <phil.keier@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.xrcon-rs: init at 1.0.2
Date: Wed, 30 Dec 2026 21:14:09 +0000
Message-ID: <609578.patch.c5fee038e1ae@nixpkgs.nixlore.dev>
In-Reply-To: <609578@nixpkgs.nixlore.dev>
References: <609578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609578/commits/c5fee038e1aeb3a382bc397183d21256b6dd3488
X-GitHub-Login: DerGrumpf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/xrcon-rs/default.nix       | 30 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/python-modules/xrcon-rs/default.nix

diff --git a/pkgs/development/python-modules/xrcon-rs/default.nix b/pkgs/development/python-modules/xrcon-rs/default.nix
new file mode 100644
index 000000000000..f24575f9798d
--- /dev/null
+++ b/pkgs/development/python-modules/xrcon-rs/default.nix
@@ -0,0 +1,30 @@
+{
+  buildPythonPackage,
+  rustPlatform,
+  xrcon,
+}:
+
+buildPythonPackage {
+  pname = "xrcon-rs";
+  inherit (xrcon) version src cargoDeps;
+  pyproject = true;
+
+  buildAndTestSubdir = "python";
+
+  nativeBuildInputs = [
+    rustPlatform.cargoSetupHook
+    rustPlatform.maturinBuildHook
+  ];
+
+  # Rust tests run in the xrcon package; there are no Python tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "xrcon" ];
+
+  passthru.skipBulkUpdate = true;
+
+  meta = {
+    inherit (xrcon.meta) homepage license maintainers;
+    description = "Python bindings for xrcon, a Xonotic rcon client";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1990af046332..f12a63ca4660 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -23463,6 +23463,8 @@ self: super: with self; {
 
   xpybutil = callPackage ../development/python-modules/xpybutil { };
 
+  xrcon-rs = callPackage ../development/python-modules/xrcon-rs { };
+
   xrootd = callPackage ../development/python-modules/xrootd { inherit (pkgs) xrootd; };
 
   xs1-api-client = callPackage ../development/python-modules/xs1-api-client { };
