From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.rosbag-resurrector: init at 0.9.0
Date: Thu, 14 May 2026 20:29:28 +0000
Message-ID: <520196.patch.986902cabe0e@nixpkgs.nixlore.dev>
In-Reply-To: <520196@nixpkgs.nixlore.dev>
References: <520196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520196/commits/986902cabe0e0efcd2c569db3ce8359bdf714743
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260514202928.dI4kNQmav1-xpotUP0Y5t9azE57WqnX5wRHn4RwU98E@z>

---
 .../rosbag-resurrector/default.nix            | 96 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 98 insertions(+)
 create mode 100644 pkgs/development/python-modules/rosbag-resurrector/default.nix

diff --git a/pkgs/development/python-modules/rosbag-resurrector/default.nix b/pkgs/development/python-modules/rosbag-resurrector/default.nix
new file mode 100644
index 000000000000..f6ce8ccfb0a0
--- /dev/null
+++ b/pkgs/development/python-modules/rosbag-resurrector/default.nix
@@ -0,0 +1,96 @@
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
+  passthru.tests.version = testers.testVersion {
+    package = finalAttrs.finalPackage;
+    command = "resurrector --version";
+  };
+
+  meta = {
+    changelog = "https://github.com/vikramnagashoka/rosbag-resurrector/releases/tag/${finalAttrs.src.tag}";
+    description = "Pandas-like analysis for robotics bag files with health checks, sync, ML export, semantic search, and WebSocket bridge.";
+    homepage = "https://github.com/vikramnagashoka/rosbag-resurrector/";
+    downloadPage = "https://github.com/vikramnagashoka/rosbag-resurrector/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ guelakais ];
+    mainProgram = "resurrector";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dfb8020fb807..71fc92f9f0e6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18788,6 +18788,8 @@ self: super: with self; {
 
   ropper = callPackage ../development/python-modules/ropper { };
 
+  rosbag-resurrector = callPackage ../development/python-modules/rosbag-resurrector { };
+
   rosbags = callPackage ../development/python-modules/rosbags { };
 
   rospkg = callPackage ../development/python-modules/rospkg { };
