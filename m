From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 094/100] python3Packages.mhcflurry: 2.5.46 -> 2.5.49
Date: Fri, 01 Jan 2027 23:23:52 +0000
Message-ID: <610352.patch.c3b10d4a9cd5@nixpkgs.nixlore.dev>
In-Reply-To: <610352@nixpkgs.nixlore.dev>
References: <610352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610352/commits/c3b10d4a9cd5cfc02aa454dab6632e82ae4253b9
X-GitHub-Login: init0-lux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/openvax/mhcflurry/compare/2.5.46...2.5.49

Changelog: https://github.com/openvax/mhcflurry/releases/tag/2.5.49
---
 pkgs/development/python-modules/mhcflurry/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mhcflurry/default.nix b/pkgs/development/python-modules/mhcflurry/default.nix
index e93a284f8a93..3e571e25da9d 100644
--- a/pkgs/development/python-modules/mhcflurry/default.nix
+++ b/pkgs/development/python-modules/mhcflurry/default.nix
@@ -31,14 +31,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mhcflurry";
-  version = "2.5.46";
+  version = "2.5.50";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openvax";
     repo = "mhcflurry";
     tag = finalAttrs.version;
-    hash = "sha256-feusKOZW8MDdIqYJLRPMHJkrqHOTjHs1RJAgYtrxT1o=";
+    hash = "sha256-gxseiuAHbN9FIaOeYgiC0NDMRIx2rzRJ11vDnThTifU=";
   };
 
   build-system = [
@@ -142,11 +142,13 @@ buildPythonPackage (finalAttrs: {
     "test_interrupted_dual_format_calibration_loads_the_newer_file"
 
     # Release tooling: requires the source tree to be a git checkout
+    "test_attached_slurm_and_gcp_produce_consumable_local_run_dir"
     "test_brev_postprocess_archive_includes_release_holdout"
     "test_deploy_creates_draft_noninteractively_with_release_notes"
     "test_deploy_packages_only_requested_processing_variants"
     "test_deploy_rejects_artifacts_from_a_different_commit"
     "test_deploy_trained_models_presentation_only_packages_single_tarball"
+    "test_detached_modal_submission_with_confirm_provision_exits_after_submit"
     "test_release_workflow_brev_prepare_uses_remote_postprocess"
     "test_release_workflow_ssh_preflight_is_dry_run_visible"
     "test_release_workflow_validates_selected_runplz_interpreter"
