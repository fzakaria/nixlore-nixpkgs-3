From: "alejandro-angulo" <iam@alejandr0angul0.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: patch roborock snapshots for python-roborock 7.41.0
Date: Mon, 28 Dec 2026 03:20:03 +0000
Message-ID: <608326.patch.94c8b56fcc16@nixpkgs.nixlore.dev>
In-Reply-To: <608326@nixpkgs.nixlore.dev>
References: <608326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608326/commits/94c8b56fcc1660011f27a9f5bd9f87fca2bd26cc
X-GitHub-Login: alejandro-angulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python-roborock 7.41.0 added new state/error/mode codes for newer
devices (e.g. dancing_mode, sorting_items). Home Assistant 2026.12.3
still pins python-roborock 7.26.1, so update the component test
snapshots to account for the additional enum values exposed by the
status sensor.

This is a downstream compatibility patch and can be removed once Home
Assistant pins python-roborock >= 7.41.0.

Assisted-by: MoonshotAI Kimi K2.7 Code <moonshotai/kimi-k2.7-code>
---
 pkgs/servers/home-assistant/default.nix       |  6 ++
 .../roborock-python-7.41-snapshot.patch       | 96 +++++++++++++++++++
 2 files changed, 102 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/patches/roborock-python-7.41-snapshot.patch

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 6339c131e3ab..a3a6ae5ec048 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -215,6 +215,12 @@ python3Packages.buildPythonApplication rec {
     # Fix compatibility with pyotp 2.12
     # Upstream PR: https://github.com/home-assistant/core/pull/198171
     ./patches/pyotp-2.12.patch
+
+    # python-roborock 7.41.0 added new state/error/mode codes that the status
+    # sensor exposes as enum options. HA 2026.12.3 pins python-roborock==7.26.1,
+    # so this is a downstream compatibility patch. Remove once HA pins
+    # python-roborock >= 7.41.0.
+    ./patches/roborock-python-7.41-snapshot.patch
   ];
 
   postPatch = ''
diff --git a/pkgs/servers/home-assistant/patches/roborock-python-7.41-snapshot.patch b/pkgs/servers/home-assistant/patches/roborock-python-7.41-snapshot.patch
new file mode 100644
index 000000000000..1c982ec78b24
--- /dev/null
+++ b/pkgs/servers/home-assistant/patches/roborock-python-7.41-snapshot.patch
@@ -0,0 +1,96 @@
+--- a/tests/components/roborock/snapshots/test_sensor.ambr
++++ b/tests/components/roborock/snapshots/test_sensor.ambr
+@@ -59,6 +59,7 @@
+     'area_id': None,
+     'capabilities': dict({
+       <SensorEntityCapabilityAttribute.OPTIONS: 'options'>: list([
++        'unknown',
+         'none',
+         'dirty_tank_full',
+         'water_level_sensor_stuck',
+@@ -73,6 +74,8 @@
+         'battery_temperature_protection_e0',
+         'battery_temperature_protection',
+         'power_adapter_error',
++        'dirty_tank_or_filter_not_installed',
++        'squeegee_out_of_position',
+         'dirty_charging_contacts',
+         'low_battery',
+         'battery_under_10',
+@@ -114,6 +117,7 @@
+       <EntityStateAttribute.DEVICE_CLASS: 'device_class'>: 'enum',
+       <EntityStateAttribute.FRIENDLY_NAME: 'friendly_name'>: 'Dyad Pro Error',
+       <SensorEntityCapabilityAttribute.OPTIONS: 'options'>: list([
++        'unknown',
+         'none',
+         'dirty_tank_full',
+         'water_level_sensor_stuck',
+@@ -128,6 +132,8 @@
+         'battery_temperature_protection_e0',
+         'battery_temperature_protection',
+         'power_adapter_error',
++        'dirty_tank_or_filter_not_installed',
++        'squeegee_out_of_position',
+         'dirty_charging_contacts',
+         'low_battery',
+         'battery_under_10',
+@@ -282,6 +288,7 @@
+         'reserving',
+         'mop_washing_paused',
+         'dusting_mode',
++        'combination',
+       ]),
+     }),
+     'config_entry_id': <ANY>,
+@@ -337,6 +344,7 @@
+         'reserving',
+         'mop_washing_paused',
+         'dusting_mode',
++        'combination',
+       ]),
+     }),
+     'context': <ANY>,
+@@ -2420,6 +2428,10 @@
+         'patrol',
+         'attaching_the_mop',
+         'detaching_the_mop',
++        'dancing_mode',
++        'sorting_items',
++        'remote_control_to_pick_up',
++        'retracting_the_arm',
+         'charging_complete',
+         'device_offline',
+         'locked',
+@@ -2500,6 +2512,10 @@
+         'patrol',
+         'attaching_the_mop',
+         'detaching_the_mop',
++        'dancing_mode',
++        'sorting_items',
++        'remote_control_to_pick_up',
++        'retracting_the_arm',
+         'charging_complete',
+         'device_offline',
+         'locked',
+@@ -3685,6 +3701,10 @@
+         'patrol',
+         'attaching_the_mop',
+         'detaching_the_mop',
++        'dancing_mode',
++        'sorting_items',
++        'remote_control_to_pick_up',
++        'retracting_the_arm',
+         'charging_complete',
+         'device_offline',
+         'locked',
+@@ -3765,6 +3785,10 @@
+         'patrol',
+         'attaching_the_mop',
+         'detaching_the_mop',
++        'dancing_mode',
++        'sorting_items',
++        'remote_control_to_pick_up',
++        'retracting_the_arm',
+         'charging_complete',
+         'device_offline',
+         'locked',
