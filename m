From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mhcflurry: 2.5.43 -> 2.5.45
Date: Wed, 23 Dec 2026 23:47:57 +0000
Message-ID: <606706.patch.dbbb4df3185b@nixpkgs.nixlore.dev>
In-Reply-To: <606706@nixpkgs.nixlore.dev>
References: <606706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606706/commits/dbbb4df3185b57e1c953ff29456d7f86bb23b9cd
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223234757.7l4BO1lIlXKpUM59cqPXmnKMIiEMQP-C5iqXmmRSUOE@z>

Diff: https://github.com/openvax/mhcflurry/compare/2.5.43...2.5.45

Changelog: https://github.com/openvax/mhcflurry/releases/tag/2.5.45
---
 pkgs/development/python-modules/mhcflurry/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mhcflurry/default.nix b/pkgs/development/python-modules/mhcflurry/default.nix
index 5c1a83b1300a..08dc8cf2f900 100644
--- a/pkgs/development/python-modules/mhcflurry/default.nix
+++ b/pkgs/development/python-modules/mhcflurry/default.nix
@@ -31,14 +31,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mhcflurry";
-  version = "2.5.43";
+  version = "2.5.45";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openvax";
     repo = "mhcflurry";
     tag = finalAttrs.version;
-    hash = "sha256-Ufx5VeLv5eE+NKLnMInFUMeY+rJP4l4crarz6iH1OiQ=";
+    hash = "sha256-7qahITwEdnXqV6CiGZ96uqRl8voefqFQ+nxZx9QWXNk=";
   };
 
   build-system = [
@@ -122,11 +122,14 @@ buildPythonPackage (finalAttrs: {
     "test_run_cluster_parallelism"
     "test_run_parallel"
     "test_run_serial"
+    "test_saved_presentation_prediction_does_not_import_sklearn"
     "test_selected_peptides_mhcflurry_matches_csv"
     "test_selected_peptides_netmhcpan_affinity_close"
     "test_speed_allele_specific"
     "test_speed_pan_allele"
     "test_stdout_contains_only_parseable_csv"
+    "test_stream_preserves_members_and_releases_networks"
+    "test_stream_survives_serialization"
     "test_training_is_reproducible_from_seed"
     "test_training_retains_noncanonical_allele_names"
 
