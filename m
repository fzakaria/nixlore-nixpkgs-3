From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.rosbag-resurrector: init at 0.9.0
Date: Thu, 14 May 2026 20:29:27 +0000
Message-ID: <520196.patch.a7ffd9a1cca7@nixpkgs.nixlore.dev>
In-Reply-To: <520196@nixpkgs.nixlore.dev>
References: <520196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520196/commits/a7ffd9a1cca79c55e4e039697514025479f256dc
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260514202927.9sE_JvyWv6w7eIbahZUSFI74gtxkjgWG-WI9fPs2FPo@z>

co-authored by: doronbehar doron.behar@gmail.com
---
 .../rosbag-resurrector/default.nix            | 132 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 134 insertions(+)
 create mode 100644 pkgs/development/python-modules/rosbag-resurrector/default.nix

diff --git a/pkgs/development/python-modules/rosbag-resurrector/default.nix b/pkgs/development/python-modules/rosbag-resurrector/default.nix
new file mode 100644
index 000000000000..e44fdaf314fe
--- /dev/null
+++ b/pkgs/development/python-modules/rosbag-resurrector/default.nix
@@ -0,0 +1,132 @@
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
+let
+  # the flaky tests would always crash the buildprocess because of a timeout
+  # thei're induce. They needed to be enabled as passthru
+  flakyTests = [
+    "bridge_keeps_serving_past_a_pipe_buffer_of_access_log"
+    "start_works_when_log_dir_cannot_be_created"
+    "bridge_streams_what_it_can_with_the_loaded_definitions"
+  ];
+in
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
+  disabledTests = flakyTests;
+  pythonImportsCheck = [ "resurrector" ];
+
+  passthru.tests.flaky = finalAttrs.finalPackage.overrideAttrs {
+    # Keep the non-flaky tests disabled
+    disabledTests = lib.subtractLists finalAttrs.disabledTests flakyTests;
+    enabledTests = flakyTests;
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
index 93c63492a3bb..51b6f805527c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18832,6 +18832,8 @@ self: super: with self; {
 
   ropper = callPackage ../development/python-modules/ropper { };
 
+  rosbag-resurrector = callPackage ../development/python-modules/rosbag-resurrector { };
+
   rosbags = callPackage ../development/python-modules/rosbags { };
 
   rospkg = callPackage ../development/python-modules/rospkg { };
