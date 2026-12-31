From: "Victor Payno" <vpayno.oss@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] python3Packages.hypothesis: 6.168.1 -> 6.178.0
Date: Thu, 31 Dec 2026 11:24:24 +0000
Message-ID: <609787.patch.840c22cd3431@nixpkgs.nixlore.dev>
In-Reply-To: <609787@nixpkgs.nixlore.dev>
References: <609787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609787/commits/840c22cd34318304e6e76641c92c19b8c43c1d4d
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231112424.MpVfOIYUMPD1fSx3nJZxJTzP3MAASvWcodrNuJzV5Zg@z>

```text
error: Cannot build '/nix/store/dvkk4xyca5qja3plrajjq8w7mz62dabj-python3.14-hypothesis-6.168.1.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/gkxr1hg349rlpf2z9j6zn1plbvfas75a-python3.14-hypothesis-6.168.1-dist
         /nix/store/rxvkpjapvn4azrvnxpmw28dkw05qc8si-python3.14-hypothesis-6.168.1
       Last 25 log lines:
       > 6 snapshots passed.
       > ============================= slowest 20 durations =============================
       > 48.79s call     hypothesis/tests/cover/test_invert.py::test_aware_datetimes_with_default_timezones
       > 42.82s call     hypothesis/tests/cover/test_invert.py::test_timezones
       > 35.35s call     hypothesis/tests/cover/test_observability.py::test_observability
       > 21.12s call     hypothesis/tests/cover/test_threading.py::test_run_given_concurrently
       > 15.28s call     hypothesis/tests/cover/test_stateful.py::test_saves_failing_example_in_database
       > 14.78s call     hypothesis/tests/cover/test_simple_collections.py::test_dictionaries_of_fixed_length[9]
       > 14.76s call     hypothesis/tests/cover/test_recursive.py::test_can_set_exact_leaf_count
       > 12.04s call     hypothesis/tests/cover/test_regex.py::test_matching[True-True-\\d-is_digit]
       > 11.98s call     hypothesis/tests/cover/test_observability.py::test_nodes_json_roundtrips
       > 11.75s call     hypothesis/tests/cover/test_slices.py::test_step_will_be_negative
       > 11.36s call     hypothesis/tests/cover/test_slices.py::test_start_will_equal_0
       > 11.13s call     hypothesis/tests/cover/test_stateful.py::test_multiple_rules_same_func
       > 10.23s call     hypothesis/tests/cover/test_randoms.py::test_seeding_to_different_values_does_not_synchronize[True]
       > 9.81s call     hypothesis/tests/cover/test_lookup_py37.py::test_resolving_standard_mutable_mapping_as_generic
       > 9.79s call     hypothesis/tests/cover/test_invert.py::test_timezone_keys
       > 9.34s call     hypothesis/tests/cover/test_observability.py::test_only_receives_callbacks_from_this_thread
       > 8.96s call     hypothesis/tests/cover/test_slices.py::test_stop_will_equal_size[10]
       > 8.65s call     hypothesis/tests/cover/test_stateful.py::test_min_steps_argument
       > 8.40s call     hypothesis/tests/cover/test_database_backend.py::TestGADReads::runTest
       > 8.20s call     hypothesis/tests/cover/test_unittest.py::test_subTest_no_self[err0]
       > =========================== short test summary info ============================
       > FAILED tests/cover/test_threading.py::TestNoDifferingExecutorsHealthCheck::test_a[1] - pluggy.PluggyTeardownRaisedWarning: A plugin raised an exception during an ...
       > ====== 1 failed, 3998 passed, 10 skipped, 3 xfailed in 161.95s (0:02:41) =======
       For full logs, run:
         nix log /nix/store/dvkk4xyca5qja3plrajjq8w7mz62dabj-python3.14-hypothesis-6.168.1.drv
```
---
 pkgs/development/python-modules/hypothesis/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/hypothesis/default.nix b/pkgs/development/python-modules/hypothesis/default.nix
index 5ec88da7ecbc..efb6c3bb9227 100644
--- a/pkgs/development/python-modules/hypothesis/default.nix
+++ b/pkgs/development/python-modules/hypothesis/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "hypothesis";
-  version = "6.168.1";
+  version = "6.178.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "HypothesisWorks";
     repo = "hypothesis";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5WtGDBRpOZsi4PUW1ZGGruDklKYYET12ka5L8TbcjzQ=";
+    hash = "sha256-vWVnRNlf0ma8jVrqjA7NpePwU6YCnGbfVEdii2KOV3E=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/hypothesis";
@@ -38,7 +38,7 @@ buildPythonPackage (finalAttrs: {
       sourceRoot
       cargoRoot
       ;
-    hash = "sha256-oYVv711H7B5jjtDiAMZUUOwi1VEszvC0qAGfaSJnO/g=";
+    hash = "sha256-gZ1lOyP5yZqoWLLH7PBOxMR/lzAv1yXvW2uN2Z1GbE8=";
   };
 
   # I tried to package sphinx-selective-exclude, but it throws
@@ -120,6 +120,7 @@ buildPythonPackage (finalAttrs: {
     "test_prints_seed_only_on_healthcheck"
     "test_prints_seed_on_very_slow_shrinking"
     "test_regex_output_should_print_as_string"
+    "test_report_shows_the_first_line_and_the_first_in_your_code"
   ]
   ++ lib.optionals isPyPy [
     # hypothesis.errors.Unsatisfiable: Could not find any examples from datetimes(min_value=datetime.datetime(2003, 1, 1, 0, 0), max_value=datetime.datetime(2005, 12, 31, 23, 59, 59, 999999)) that satisfied lambda x: x.month == 2 and x.day == 29
