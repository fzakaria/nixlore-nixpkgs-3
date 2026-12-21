From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.torchrl: skip flaky tests on aarch64-linux
Date: Mon, 21 Dec 2026 22:28:44 +0000
Message-ID: <605745.patch.502f50051ce6@nixpkgs.nixlore.dev>
In-Reply-To: <605745@nixpkgs.nixlore.dev>
References: <605745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605745/commits/502f50051ce6ae6fd2a0819c336cd363a933e809
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/torchrl/default.nix         | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/development/python-modules/torchrl/default.nix b/pkgs/development/python-modules/torchrl/default.nix
index 187494e46ee6..07fc880a70b8 100644
--- a/pkgs/development/python-modules/torchrl/default.nix
+++ b/pkgs/development/python-modules/torchrl/default.nix
@@ -375,6 +375,24 @@ buildPythonPackage (finalAttrs: {
     "test/transforms/test_observation_transforms.py::TestObservationNorm::test_compile_fullgraph[True]"
   ]
   ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
+    # Flaky: ray.exceptions.OutOfMemoryError due to memory pressure on the build machine
+    "test/rb/test_rb_distributed.py::TestRayRB"
+    "test/test_loggers.py::TestRayLogger"
+    "test/services/test_python_executor_service.py::TestPythonInterpreterWithService::test_interpreter_execution_with_service"
+
+    # Flaky process, distributed, and synchronization tests
+    "test/collectors/test_evaluator.py::TestEvaluatorProcessBackendAsMultiCollector::test_process_backend_async_eval"
+    "test/envs/test_auto_reset.py::TestNonTensorEnv::test_parallel_large_non_tensor_does_not_deadlock"
+    "test/rb/test_rb_core.py::TestReplayBufferExport::test_shared_buffer_blocks_producer_process"
+    "test/test_collectors.py::TestCollectorGeneric::test_multiprocess_shutdown_is_bounded_and_idempotent"
+    "test/test_distributed.py::TestDistributedCollector::test_collector_shutdown_clears_python_processes"
+    "test/test_distributed.py::TestDistributedCollector::test_distributed_collector_class"
+    "test/test_inference_server.py::TestAsyncBatchedCollector::test_cpu_affinity[1-True]"
+    "test/test_loggers.py::TestProcessLogger::test_owner_clients_fifo_video_and_errors"
+
+    # Flaky: torch.compile with fullgraph=True found no compiled frames
+    "test/transforms/test_observation_transforms.py::TestObservationNorm::test_compile_fullgraph[False]"
+
     # aarch64-linux fails cpuinfo test, because /sys/devices/system/cpu/ does not exist in the sandbox:
     # RuntimeError: Failed to initialize cpuinfo!
     "test/modules/test_actor.py::TestDiffusionActor::test_reduced_precision_schedule"
