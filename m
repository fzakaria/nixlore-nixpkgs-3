From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.rosbag-resurrector: init at 0.9.0
Date: Thu, 14 May 2026 20:29:27 +0000
Message-ID: <520196.patch.155e2b057c0a@nixpkgs.nixlore.dev>
In-Reply-To: <520196@nixpkgs.nixlore.dev>
References: <520196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520196/commits/155e2b057c0a5f39741a44042466916cd061399d
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../rosbag-resurrector/default.nix            | 135 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 137 insertions(+)
 create mode 100644 pkgs/development/python-modules/rosbag-resurrector/default.nix

diff --git a/pkgs/development/python-modules/rosbag-resurrector/default.nix b/pkgs/development/python-modules/rosbag-resurrector/default.nix
new file mode 100644
index 000000000000..0198220643b0
--- /dev/null
+++ b/pkgs/development/python-modules/rosbag-resurrector/default.nix
@@ -0,0 +1,135 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  fetchNpmDeps,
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
+  # nativeBuildInputs
+  nodejs,
+  npmHooks,
+
+  # tests
+  psutil,
+  pytest-asyncio,
+  pytestCheckHook,
+}:
+#
+buildPythonPackage (finalAttrs: {
+  pname = "rosbag-resurrector";
+  version = "0.9.0";
+  pyproject = true;
+
+  # fetchers
+  src = fetchFromGitHub {
+    owner = "vikramnagashoka";
+    repo = "rosbag-resurrector";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-r1GwP9ObqtOTkQ41h4+GbiNgTfepvKhGywRv8/wPgk4=";
+  };
+
+  # this dashboard appears if you write resurrector dashboard
+  npmDeps = fetchNpmDeps {
+    inherit (finalAttrs) src;
+    sourceRoot = "${finalAttrs.src.name}/${finalAttrs.npmRoot}";
+    hash = "sha256-n1oPgRiC5UKeFVZQVh6l1x5CqUXf5PqmI1yUpA+yziY=";
+  };
+
+  npmRoot = "resurrector/dashboard/app";
+
+  # python dependencies
+  build-system = [
+    setuptools
+  ];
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
+  # dashboard specific dependencies
+  nativeBuildInputs = [
+    nodejs
+    npmHooks.npmConfigHook
+  ];
+
+  # dashboard specific build process
+  preBuild = ''
+    npm --prefix $npmRoot run build
+  '';
+
+  # The prebuilt dashboard was not functional
+  postPatch = ''
+    rm -rf resurrector/dashboard/static
+  '';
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
+  passthru.tests.flaky = finalAttrs.finalPackage.overrideAttrs {
+    # the flaky tests would always crash the buildprocess
+    # therefore they're added ass passthru tests
+    disabledTests = [ ];
+    enabledTests = [
+      "bridge_keeps_serving_past_a_pipe_buffer_of_access_log"
+      "start_works_when_log_dir_cannot_be_created"
+      "bridge_streams_what_it_can_with_the_loaded_definitions"
+    ];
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
index 90d9880e0542..59c0e28fc9eb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18828,6 +18828,8 @@ self: super: with self; {
 
   ropper = callPackage ../development/python-modules/ropper { };
 
+  rosbag-resurrector = callPackage ../development/python-modules/rosbag-resurrector { };
+
   rosbags = callPackage ../development/python-modules/rosbags { };
 
   rospkg = callPackage ../development/python-modules/rospkg { };
