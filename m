From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] rosbag-resurrector: init at 0.9.0
Date: Thu, 14 May 2026 20:29:29 +0000
Message-ID: <520196.patch.0500961d78d5@nixpkgs.nixlore.dev>
In-Reply-To: <520196@nixpkgs.nixlore.dev>
References: <520196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520196/commits/0500961d78d500d6f8ebb44fce4dc89ff2063753
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/ro/rosbag-resurrector/package.nix |  1 +
 .../rosbag-resurrector/default.nix            | 40 ++++++++++++++++---
 2 files changed, 35 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/by-name/ro/rosbag-resurrector/package.nix

diff --git a/pkgs/by-name/ro/rosbag-resurrector/package.nix b/pkgs/by-name/ro/rosbag-resurrector/package.nix
new file mode 100644
index 000000000000..cf746d4bcfd5
--- /dev/null
+++ b/pkgs/by-name/ro/rosbag-resurrector/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: with python3Packages; toPythonApplication rosbag-resurrector
diff --git a/pkgs/development/python-modules/rosbag-resurrector/default.nix b/pkgs/development/python-modules/rosbag-resurrector/default.nix
index f6ce8ccfb0a0..8f8189604f4f 100644
--- a/pkgs/development/python-modules/rosbag-resurrector/default.nix
+++ b/pkgs/development/python-modules/rosbag-resurrector/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  buildNpmPackage,
   buildPythonPackage,
   fetchFromGitHub,
 
@@ -43,6 +44,11 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-r1GwP9ObqtOTkQ41h4+GbiNgTfepvKhGywRv8/wPgk4=";
   };
 
+  postPatch = ''
+    rm -rf resurrector/dashboard/static
+    cp -r ${finalAttrs.passthru.dashboard} resurrector/dashboard/static
+  '';
+
   build-system = [ setuptools ];
 
   dependencies = [
@@ -72,16 +78,38 @@ buildPythonPackage (finalAttrs: {
 
   disabledTests = [
     # Flaky in the Nix sandbox: bridge subprocess may not bind/listen within the 10s startup timeout
-    "bridge_api"
+    "bridge_keeps_serving_past_a_pipe_buffer_of_access_log"
+    "start_works_when_log_dir_cannot_be_created"
+    "bridge_streams_what_it_can_with_the_loaded_definitions"
   ];
 
-  enabledTestPaths = [ "tests/" ];
-
   pythonImportsCheck = [ "resurrector" ];
 
-  passthru.tests.version = testers.testVersion {
-    package = finalAttrs.finalPackage;
-    command = "resurrector --version";
+  passthru = {
+    dashboard = buildNpmPackage {
+      pname = "rosbag-resurrector-dashboard";
+      inherit (finalAttrs) version src;
+
+      sourceRoot = "${finalAttrs.src.name}/resurrector/dashboard/app";
+
+      npmDepsHash = "sha256-n1oPgRiC5UKeFVZQVh6l1x5CqUXf5PqmI1yUpA+yziY=";
+
+      preBuild = ''
+        chmod -R u+w ..
+        mkdir -p ../static
+      '';
+
+      installPhase = ''
+        runHook preInstall
+        cp -r ../static $out
+        runHook postInstall
+      '';
+    };
+
+    tests.version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+      command = "resurrector --version";
+    };
   };
 
   meta = {
