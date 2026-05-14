From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.rosbag-resurrector: init at 0.9.0
Date: Thu, 14 May 2026 20:29:27 +0000
Message-ID: <520196.patch.a2da31a5f7e8@nixpkgs.nixlore.dev>
In-Reply-To: <520196@nixpkgs.nixlore.dev>
References: <520196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520196/commits/a2da31a5f7e880aa29526e023af6ea60603e263b
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../rosbag-resurrector/default.nix            | 124 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   3 +
 2 files changed, 127 insertions(+)
 create mode 100644 pkgs/development/python-modules/rosbag-resurrector/default.nix

diff --git a/pkgs/development/python-modules/rosbag-resurrector/default.nix b/pkgs/development/python-modules/rosbag-resurrector/default.nix
new file mode 100644
index 000000000000..f25a97dc4754
--- /dev/null
+++ b/pkgs/development/python-modules/rosbag-resurrector/default.nix
@@ -0,0 +1,124 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  duckdb,
+  fastapi,
+  h5py,
+  httpx,
+  mcap,
+  mcap-ros2-support,
+  numpy,
+  pandas,
+  pillow,
+  plotly,
+  polars,
+  pyarrow,
+  rich,
+  typer,
+  uvicorn,
+  websockets,
+
+  # tests
+  psutil,
+  pytest-asyncio,
+  pytestCheckHook,
+  testers,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "rosbag-resurrector";
+  version = "0.9.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "vikramnagashoka";
+    repo = "rosbag-resurrector";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-r1GwP9ObqtOTkQ41h4+GbiNgTfepvKhGywRv8/wPgk4=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    duckdb
+    fastapi
+    h5py
+    httpx
+    mcap
+    mcap-ros2-support
+    numpy
+    pandas
+    pillow
+    plotly
+    polars
+    pyarrow
+    rich
+    typer
+    uvicorn
+    websockets
+  ];
+
+  nativeCheckInputs = [
+    psutil
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  disabledTests = [
+    # Flaky in the Nix sandbox: bridge subprocess may not bind/listen within the 10s startup timeout
+    "bridge_api"
+  ];
+
+  enabledTestPaths = [ "tests/" ];
+
+  pythonImportsCheck = [ "resurrector" ];
+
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
+    tests = {
+      flaky = finalAttrs.finalPackage.overrideAttrs {
+        disabledTests = [ ];
+        enabledTests = [
+          "bridge_keeps_serving_past_a_pipe_buffer_of_access_log"
+          "start_works_when_log_dir_cannot_be_created"
+          "bridge_streams_what_it_can_with_the_loaded_definitions"
+        ];
+      };
+    };
+  };
+
+  meta = {
+    changelog = "https://github.com/vikramnagashoka/rosbag-resurrector/releases/tag/${finalAttrs.src.tag}";
+    description = "Pandas-like analysis for robotics bag files with health checks, sync, ML export, semantic search, and WebSocket bridge";
+    homepage = "https://github.com/vikramnagashoka/rosbag-resurrector/";
+    downloadPage = "https://github.com/vikramnagashoka/rosbag-resurrector/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ guelakais ];
+    mainProgram = "resurrector";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6d6be9a2c5eb..59c0e28fc9eb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10884,6 +10884,7 @@ self: super: with self; {
   mcap = callPackage ../development/python-modules/mcap { };
 
   mcap-protobuf-support = callPackage ../development/python-modules/mcap-protobuf-support { };
+
   mcap-ros2-support = callPackage ../development/python-modules/mcap-ros2-support { };
 
   mccabe = callPackage ../development/python-modules/mccabe { };
@@ -18827,6 +18828,8 @@ self: super: with self; {
 
   ropper = callPackage ../development/python-modules/ropper { };
 
+  rosbag-resurrector = callPackage ../development/python-modules/rosbag-resurrector { };
+
   rosbags = callPackage ../development/python-modules/rosbags { };
 
   rospkg = callPackage ../development/python-modules/rospkg { };
