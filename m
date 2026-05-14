From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.rosbag-resurrector: init at 0.9.0
Date: Thu, 14 May 2026 20:29:27 +0000
Message-ID: <520196.patch.01a8201b9363@nixpkgs.nixlore.dev>
In-Reply-To: <520196@nixpkgs.nixlore.dev>
References: <520196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520196/commits/01a8201b93632c4eaed5721bd584a7289c4e3d5f
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260514202927.GAL2tdKH7rcWlA8raCVmIwJx2VL5CHfBUX07j-iSVIQ@z>

---
 .../by-name/ro/rosbag-resurrector/package.nix |   1 +
 .../rosbag-resurrector/default.nix            | 132 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   3 +
 3 files changed, 136 insertions(+)
 create mode 100644 pkgs/by-name/ro/rosbag-resurrector/package.nix
 create mode 100644 pkgs/development/python-modules/rosbag-resurrector/default.nix

diff --git a/pkgs/by-name/ro/rosbag-resurrector/package.nix b/pkgs/by-name/ro/rosbag-resurrector/package.nix
new file mode 100644
index 000000000000..cf746d4bcfd5
--- /dev/null
+++ b/pkgs/by-name/ro/rosbag-resurrector/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: with python3Packages; toPythonApplication rosbag-resurrector
diff --git a/pkgs/development/python-modules/rosbag-resurrector/default.nix b/pkgs/development/python-modules/rosbag-resurrector/default.nix
new file mode 100644
index 000000000000..f8b966beda26
--- /dev/null
+++ b/pkgs/development/python-modules/rosbag-resurrector/default.nix
@@ -0,0 +1,132 @@
+{
+  lib,
+  buildNpmPackage,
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
+  #The Prebuild dashboard was not functional
+  postPatch = ''
+    rm -rf resurrector/dashboard/static
+    cp -r ${finalAttrs.passthru.dashboard} resurrector/dashboard/static
+  '';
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
+    "bridge_keeps_serving_past_a_pipe_buffer_of_access_log"
+    "start_works_when_log_dir_cannot_be_created"
+    "bridge_streams_what_it_can_with_the_loaded_definitions"
+  ];
+
+  pythonImportsCheck = [ "resurrector" ];
+
+  passthru = {
+    # this dashboard appears if you write resurrector dashboard
+    # It's not really functional without rosbag-resurrector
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
