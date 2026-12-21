From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.spook: 5.12.0 -> 6.1.0
Date: Mon, 21 Dec 2026 02:01:31 +0000
Message-ID: <605311.patch.0a7d59eeb739@nixpkgs.nixlore.dev>
In-Reply-To: <605311@nixpkgs.nixlore.dev>
References: <605311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605311/commits/0a7d59eeb7396ba7a37537d789c90e6ec95e1076
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/frenck/spook/releases/tag/v6.0.0
Changelog: https://github.com/frenck/spook/releases/tag/v6.1.0
Diff: https://github.com/frenck/spook/compare/v5.12.0...v6.1.0
---
 .../custom-components/spook/package.nix       | 108 +++++++++++-------
 .../remove-sub-integration-symlink-hack.patch |  17 +--
 2 files changed, 76 insertions(+), 49 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/spook/package.nix b/pkgs/servers/home-assistant/custom-components/spook/package.nix
index e7c9ac48744d..ae306ff3586a 100644
--- a/pkgs/servers/home-assistant/custom-components/spook/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/spook/package.nix
@@ -3,22 +3,27 @@
   buildHomeAssistantComponent,
   cronsim,
   fetchFromGitHub,
+  fetchNpmDeps,
+  fonttools,
   home-assistant,
+  nodejs,
+  npmHooks,
   pytest-cov-stub,
   pytest-freezer,
   pytest-homeassistant,
   pytestCheckHook,
+  skia-pathops,
 }:
 buildHomeAssistantComponent (finalAttrs: {
   owner = "frenck";
   domain = "spook";
-  version = "5.12.0";
+  version = "6.1.0";
 
   src = fetchFromGitHub {
     inherit (finalAttrs) owner;
     repo = finalAttrs.domain;
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hQ0yfPUNoWMYL0gGuyqesH0YP4AvMHR8jhWgBJZpt8Q=";
+    hash = "sha256-BEJclB9VQDHIgWC/znotrqccVv8O28UeEP1G4UL4iVE=";
   };
 
   patches = [
@@ -30,59 +35,78 @@ buildHomeAssistantComponent (finalAttrs: {
       --replace-fail '"version": "0.0.0"' '"version": "${finalAttrs.version}"'
   '';
 
+  npmDeps = fetchNpmDeps {
+    src = "${finalAttrs.src}/frontend";
+    name = "spook-${finalAttrs.version}-npm-deps";
+    hash = "sha256-9wrESqzOXfUJsEzXPQa7ag69MBcwO6WrBc7Lucr+s3Y=";
+  };
+
+  npmRoot = "frontend";
+
+  nativeBuildInputs = [
+    nodejs
+    npmHooks.npmConfigHook
+    npmHooks.npmBuildHook
+  ];
+
+  preBuild = ''
+    cd frontend
+  '';
+
+  npmBuildScript = "build:release";
+
+  postBuild = ''
+    cd ..
+  '';
+
   dependencies = [
     cronsim
+    skia-pathops
   ];
 
+  postInstall = ''
+    mkdir -p $out/design/icons
+    cp -r design/icons/keywords $out/design/icons/
+  '';
+
   nativeCheckInputs = [
+    fonttools
     home-assistant
     pytest-cov-stub
     pytest-freezer
     pytest-homeassistant
     pytestCheckHook
-  ];
-
-  disabledTests = [
-    # The sub-integration symlink hack is patched out by us
-    "test_remove_entry_unlinks_sub_integrations"
-    "test_setup_entry_loads_freshly_linked_sub_integration"
-    "test_setup_entry_restarts_for_helpers_left_without_their_link"
-
-    # snapshot is outdated
-    "test_automation_case[conversation-trigger-slots-and-response-template]"
-
-    # tests need to be updated for 2026.12.0 but
-    # https://github.com/frenck/spook/pull/2471 doesn't apply cleanly
-    "test_a_floor_that_got_an_area_since_is_left_alone"
-    "test_a_label_put_to_use_since_is_left_alone"
-    "test_a_registered_device_is_updated"
-    "test_an_area_that_filled_up_since_is_left_alone"
-    "test_an_automation_cannot_write_markup_into_the_notes_either"
-    "test_device_is_spooks_and_runs_its_version"
-    "test_explain_ghost_offers_what_the_menu_offers"
-    "test_fix_flow_ignore_option_dismisses_issue"
-    "test_fix_flow_manage_option_keeps_area"
-    "test_fix_flow_remove_keeps_minimum_members"
-    "test_fix_flow_remove_skips_now_known_tracker"
-    "test_fix_flow_remove_survives_already_removed_area"
-    "test_fix_flow_remove_yaml_group_aborts"
-    "test_fix_flow_remove_yaml_person_aborts"
-    "test_fix_ghost_leaves_a_form_to_a_person"
-    "test_fix_ghost_refuses_what_the_flow_does_not_offer"
-    "test_ignoring_an_issue_that_just_went_still_counts"
-    "test_the_condition_ignores_an_issue_waiting_to_be_confirmed"
-    "test_the_notes_survive_a_domain_that_is_not_loaded"
-    "test_two_missing_settings_of_the_same_name_are_told_apart"
-    "test_what_gets_written_is_what_the_dialog_described"
+  ]
+  ++ lib.concatMap (component: home-assistant.getPackages component home-assistant.python3Packages) [
+    "default_config"
+    "dhcp"
+    "homekit"
+    "hue"
+    "matter"
+    "mobile_app"
+    "ssdp"
+    "thread"
+    "usb"
+    "zha"
+    "zwave_js"
   ];
 
   disabledTestPaths = [
-    # tests need to be updated for 2026.12.0 but
-    # https://github.com/frenck/spook/pull/2471 doesn't apply cleanly
-    "tests/ectoplasms/blueprint/test_update.py"
-    "tests/ectoplasms/energy/repairs/test_unknown_references_flow.py"
-    "tests/ectoplasms/lovelace/repairs/test_duplicate_resources_flow.py"
-    "tests/ectoplasms/recorder/repairs/test_orphaned_statistics_flow.py"
+    # trying to write broken filename
+    "tests/icons/test_local_icons.py::test_a_name_that_is_not_utf8_can_be_stored"
+    # re-execs breaking PYTHONPATH
+    "tests/test_reader_differential.py"
+    # The sub-integration symlink hack is patched out by us
+    "tests/test_setup.py::test_remove_entry_unlinks_sub_integrations"
+    "tests/test_setup.py::test_setup_entry_loads_freshly_linked_sub_integration"
+    "tests/test_setup.py::test_setup_entry_restarts_for_helpers_left_without_their_link"
+    # requires git
+    "tests/test_layout.py::test_nothing_names_a_moved_module_by_its_old_name"
+    # RuntimeError: Event loop is closed
+    "tests/ui_helpers/test_writing_people_and_tags.py"
+    "tests/usage/test_finding_core_references.py::test_one_unreadable_does_not_stop_the_round"
+    # timing sensitive
+    "tests/xray/test_model_benchmark.py"
   ];
 
   meta = {
diff --git a/pkgs/servers/home-assistant/custom-components/spook/remove-sub-integration-symlink-hack.patch b/pkgs/servers/home-assistant/custom-components/spook/remove-sub-integration-symlink-hack.patch
index 36f8818352d2..1948ba8cd2e1 100644
--- a/pkgs/servers/home-assistant/custom-components/spook/remove-sub-integration-symlink-hack.patch
+++ b/pkgs/servers/home-assistant/custom-components/spook/remove-sub-integration-symlink-hack.patch
@@ -1,10 +1,10 @@
 diff --git a/custom_components/spook/__init__.py b/custom_components/spook/__init__.py
-index 2b337e24..2521e2e4 100644
+index 13b9776d6..5dcd407ee 100644
 --- a/custom_components/spook/__init__.py
 +++ b/custom_components/spook/__init__.py
-@@ -95,21 +95,6 @@ def _async_restart_for_sub_integrations(hass: HomeAssistant) -> bool:
- 
- async def async_setup_entry(hass: HomeAssistant, entry: ConfigEntry) -> bool:
+@@ -152,21 +152,6 @@ def _restart(_: Event | None = None) -> None:
+ # up, that order would be harder to see, not easier.
+ async def async_setup_entry(hass: HomeAssistant, entry: ConfigEntry) -> bool:  # noqa: PLR0915  # pylint: disable=too-many-statements
      """Set up from a config entry."""
 -    # Symlink all sub integrations from Spook to the parent integrations folder.
 -    # This is a workaround for the fact that Home Assistant doesn't support
@@ -24,8 +24,11 @@ index 2b337e24..2521e2e4 100644
      # Forward async_setup_entry to ectoplasms
      await async_forward_setup_entry(hass, entry)
  
-@@ -213,4 +198,3 @@ async def async_unload_entry(hass: HomeAssistant, entry: ConfigEntry) -> bool:
+@@ -398,7 +383,6 @@ async def async_unload_entry(hass: HomeAssistant, entry: ConfigEntry) -> bool:
  
- async def async_remove_entry(hass: HomeAssistant, _: ConfigEntry) -> None:
-     """Remove a config entry."""
+ async def _async_unlink_sub_integrations(hass: HomeAssistant) -> None:
+     """Remove the links to Spook's sub integrations, off the event loop."""
 -    await hass.async_add_executor_job(unlink_sub_integrations, hass)
+ 
+ 
+ async def async_remove_entry(hass: HomeAssistant, _: ConfigEntry) -> None:
