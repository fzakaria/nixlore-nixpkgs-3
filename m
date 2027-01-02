From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiohue: 4.9.5 -> 4.9.6
Date: Sat, 02 Jan 2027 17:11:19 +0000
Message-ID: <610193.c8312190311@nixpkgs.nixlore.dev>
In-Reply-To: <610193@nixpkgs.nixlore.dev>
References: <610193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610193#issuecomment-8312190311
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 610193`
Commit: `3aa441b6e847cd46eeaf9e0ec001e1f1bb40272c`

---
### `x86_64-linux`

  ❌ 9 packages failed to build:

- home-assistant-custom-components.mitsubishi
- home-assistant-custom-components.localthings
- home-assistant-custom-components.nest_protect
- home-assistant-custom-components.moonraker
- home-assistant-custom-components.thewatchman
- home-assistant-custom-components.opendisplay
- home-assistant-custom-components.yandex-station
- home-assistant-custom-components.hcl_lighting
- home-assistant-custom-components.spook

  ✅ 39 packages built:

- home-assistant
- home-assistant-custom-components.blitzortung
- home-assistant-custom-components.elegoo_printer
- home-assistant-custom-components.cover_time_based
- home-assistant-custom-components.flightradar24
- home-assistant-custom-components.auth_oidc
- home-assistant-custom-components.bambu_lab
- home-assistant-custom-components.dreo
- home-assistant-custom-components.hochwasserportal
- home-assistant-custom-components.bermuda
- home-assistant-custom-components.llm_intents
- home-assistant-custom-components.cable_modem_monitor
- home-assistant-custom-components.midea_ac
- home-assistant-custom-components.fmd
- home-assistant-custom-components.octopus_energy
- home-assistant-custom-components.blueprints-updater
- home-assistant-custom-components.openplantbook
- home-assistant-custom-components.frigate
- home-assistant-custom-components.oref_alert
- home-assistant-custom-components.pirate-weather
- home-assistant-custom-components.philips-sonicare-ble
- home-assistant-custom-components.poise
- home-assistant-custom-components.plant
- home-assistant-custom-components.simple_pid_controller
- home-assistant-custom-components.powercalc
- home-assistant-custom-components.sleep_as_android_mqtt
- home-assistant-custom-components.systemair
- home-assistant-custom-components.hass_web_proxy
- home-assistant-custom-components.solis_modbus
- python314Packages.vtherm-api
- tests.home-assistant-components.hue
- home-assistant-custom-components.mypyllant
- home-assistant-custom-components.homewhiz
- python314Packages.aiohue
- home-assistant-custom-components.anker_solix_official
- home-assistant-custom-components.versatile_thermostat
- home-assistant-custom-components.homematicip_local
- home-assistant-custom-components.gtfs-realtime
- home-assistant-custom-components.waste_collection_schedule

---

Error logs: `x86_64-linux`

home-assistant-custom-components.mitsubishi
<pre>DEBUG:homeassistant.helpers.restore_state:Not creating cache - no saved states found
DEBUG:homeassistant.helpers.restore_state:Created cache with [] and []
------------------------------ Captured log setup ------------------------------
DEBUG    asyncio:selector_events.py:64 Using selector: EpollSelector
DEBUG    homeassistant.helpers.restore_state:restore_state.py:193 Not creating cache - no saved states found
DEBUG    homeassistant.helpers.restore_state:restore_state.py:220 Created cache with [] and []
--------------------------- Captured stderr teardown ---------------------------
DEBUG:homeassistant.core:Bus:Handling &lt;Event homeassistant_stop[L]&gt;
DEBUG:homeassistant.core:Bus:Handling &lt;Event homeassistant_final_write[L]&gt;
DEBUG:homeassistant.core:Bus:Handling &lt;Event homeassistant_close[L]&gt;
DEBUG:asyncio:Close &lt;_UnixSelectorEventLoop running=False closed=False debug=True&gt;
---------------------------- Captured log teardown -----------------------------
DEBUG    homeassistant.core:core.py:1679 Bus:Handling &lt;Event homeassistant_stop[L]&gt;
DEBUG    homeassistant.core:core.py:1679 Bus:Handling &lt;Event homeassistant_final_write[L]&gt;
DEBUG    homeassistant.core:core.py:1679 Bus:Handling &lt;Event homeassistant_close[L]&gt;
DEBUG    asyncio:base_events.py:749 Close &lt;_UnixSelectorEventLoop running=False closed=False debug=True&gt;
=========================== short test summary info ============================
FAILED tests/test_entity.py::test_mitsubishi_entity_initialization - RuntimeError: Detected code that reads `DeviceInfo[&#x27;identifiers&#x27;]`; read th...
FAILED tests/test_entity.py::test_mitsubishi_entity_initialization_with_none_data - RuntimeError: Detected code that reads `DeviceInfo[&#x27;identifiers&#x27;]`; read th...
=========== 2 failed, 119 passed, 3 deselected, 2 xfailed in 15.15s ============</pre>

home-assistant-custom-components.localthings
<pre>tests/localthings/test_camera_dash.py::test_the_tv_gets_playlist_segments_and_clock_without_login
  /nix/store/4lh7n4p4m868ngllaw2j0brb7jynj20y-homeassistant-2026.12.4/lib/python3.14/site-packages/homeassistant/components/http/auth.py:250: NotAppKeyWarning: It is recommended to use web.RequestKey instances for keys.
  https://docs.aiohttp.org/en/stable/web_advanced.html#request-s-storage
    request[KEY_AUTHENTICATED] = authenticated

tests/localthings/test_camera_stream.py::test_the_view_streams_ffmpegs_output
  /nix/store/4lh7n4p4m868ngllaw2j0brb7jynj20y-homeassistant-2026.12.4/lib/python3.14/site-packages/homeassistant/components/http/auth.py:147: NotAppKeyWarning: It is recommended to use web.RequestKey instances for keys.
  https://docs.aiohttp.org/en/stable/web_advanced.html#request-s-storage
    request[KEY_HASS_USER] = refresh_token.user

tests/localthings/test_camera_stream.py::test_the_view_streams_ffmpegs_output
  /nix/store/4lh7n4p4m868ngllaw2j0brb7jynj20y-homeassistant-2026.12.4/lib/python3.14/site-packages/homeassistant/components/http/auth.py:148: NotAppKeyWarning: It is recommended to use web.RequestKey instances for keys.
  https://docs.aiohttp.org/en/stable/web_advanced.html#request-s-storage
    request[KEY_HASS_REFRESH_TOKEN_ID] = refresh_token.id

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/localthings/test_tv_pushed_hrefs.py::test_a_tv_coming_back_never_reads_unavailable - AssertionError: assert [&#x27;/sec/tv/con.../inputsource&#x27;] == []
ERROR tests/localthings/test_observe.py::test_try_enter_observe_mode_clears_stale_notifications_on_retry - AssertionError: assert (False or False or &#x27;_run_safe_shutdown_loop&#x27; in &#x27;loc...
= 1 failed, 6096 passed, 43 skipped, 668 warnings, 1 error in 107.66s (0:01:47) =</pre>

home-assistant-custom-components.nest_protect
<pre>  https://docs.aiohttp.org/en/stable/web_advanced.html#application-s-config
    app[&quot;request&quot;] = []

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_entity.py::test_complete_topaz_device_info - RuntimeError: Detected code that reads `DeviceInfo[&#x27;connections&#x27;]`; read th...
FAILED tests/test_entity.py::test_incomplete_topaz_does_not_raise - RuntimeError: Detected code that reads `DeviceInfo[&#x27;connections&#x27;]`; read th...
FAILED tests/test_entity.py::test_incomplete_topaz_power_source_is_unknown - RuntimeError: Detected code that reads `DeviceInfo[&#x27;hw_version&#x27;]`; read the...
FAILED tests/test_entity.py::test_topaz_power_source[0-Wired] - RuntimeError: Detected code that reads `DeviceInfo[&#x27;hw_version&#x27;]`; read the...
FAILED tests/test_entity.py::test_topaz_power_source[1-Battery] - RuntimeError: Detected code that reads `DeviceInfo[&#x27;hw_version&#x27;]`; read the...
FAILED tests/test_entity.py::test_missing_where_id_does_not_raise - RuntimeError: Detected code that reads `DeviceInfo[&#x27;name&#x27;]`; read the attri...
FAILED tests/test_entity.py::test_description_takes_precedence_over_area - RuntimeError: Detected code that reads `DeviceInfo[&#x27;name&#x27;]`; read the attri...
FAILED tests/test_entity.py::test_kryptonite_device_info - RuntimeError: Detected code that reads `DeviceInfo[&#x27;identifiers&#x27;]`; read th...
FAILED tests/test_entity.py::test_incomplete_kryptonite_falls_back_to_object_key - RuntimeError: Detected code that reads `DeviceInfo[&#x27;identifiers&#x27;]`; read th...
FAILED tests/test_safety_summary.py::test_home_device_name_falls_back_without_structure_name - RuntimeError: Detected code that reads `DeviceInfo[&#x27;identifiers&#x27;]`; read th...
ERROR tests/test_lock.py::test_device_starts_with_the_fallback_name - RuntimeError: Detected code that calls `DeviceInfo.items()`; use `as_dict()...
ERROR tests/test_lock.py::test_late_location_updates_the_device_registry - RuntimeError: Detected code that calls `DeviceInfo.items()`; use `as_dict()...
ERROR tests/test_lock.py::test_unchanged_location_leaves_the_registry_alone - RuntimeError: Detected code that calls `DeviceInfo.items()`; use `as_dict()...
ERROR tests/test_lock.py::test_update_without_a_device_entry_is_a_no_op - RuntimeError: Detected code that calls `DeviceInfo.items()`; use `as_dict()...
======= 10 failed, 470 passed, 2 skipped, 2 warnings, 4 errors in 40.78s =======</pre>

home-assistant-custom-components.moonraker
<pre>tests/test_binary_sensor.py: 13 warnings
tests/test_button.py: 20 warnings
tests/test_files.py: 33 warnings
tests/test_init.py: 76 warnings
tests/test_light.py: 12 warnings
tests/test_number.py: 22 warnings
tests/test_polling.py: 8 warnings
tests/test_push.py: 24 warnings
tests/test_sensor.py: 84 warnings
tests/test_qidi_box.py: 8 warnings
tests/test_switch.py: 12 warnings
  /nix/store/4lh7n4p4m868ngllaw2j0brb7jynj20y-homeassistant-2026.12.4/lib/python3.14/site-packages/homeassistant/components/http/server.py:393: NotAppKeyWarning: It is recommended to use web.AppKey instances for keys.
  https://docs.aiohttp.org/en/stable/web_advanced.html#application-s-config
    self.app[&quot;hass&quot;] = self.hass  # For backwards compatibility

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_init.py::test_send_gcode_several_printers_order[True-1] - AssertionError: assert 4 == 2
FAILED tests/test_init.py::test_send_gcode_several_printers_order[False-2] - AssertionError: assert 6 == 2
============ 2 failed, 581 passed, 412 warnings in 66.80s (0:01:06) ============</pre>

home-assistant-custom-components.thewatchman
<pre>INFO     custom_components.watchman:__init__.py:204 Watchman integration successfully unloaded.
INFO     custom_components.watchman:__init__.py:131 Watchman integration started [0.8.6], DB: 9, Stats: 1
INFO     homeassistant.components.sensor:entity_platform.py:484 Setting up watchman.sensor
INFO     homeassistant.components.text:entity_platform.py:484 Setting up watchman.text
INFO     homeassistant.components.button:entity_platform.py:484 Setting up watchman.button
--------------------------- Captured stderr teardown ---------------------------
INFO:custom_components.watchman:Watchman integration successfully unloaded.
---------------------------- Captured log teardown -----------------------------
INFO     custom_components.watchman:__init__.py:204 Watchman integration successfully unloaded.
=============================== warnings summary ===============================
../../nix/store/4lh7n4p4m868ngllaw2j0brb7jynj20y-homeassistant-2026.12.4/lib/python3.14/site-packages/homeassistant/components/http/server.py:249
  /nix/store/4lh7n4p4m868ngllaw2j0brb7jynj20y-homeassistant-2026.12.4/lib/python3.14/site-packages/homeassistant/components/http/server.py:249: DeprecationWarning: Inheritance class HomeAssistantApplication from web.Application is discouraged
    class HomeAssistantApplication(web.Application):

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
4 snapshots passed.
=========================== short test summary info ============================
FAILED tests/test_file_size_limit.py::test_parser_file_size_limit_end_to_end - AssertionError: Large file should be evicted when enforce_file_size is True
=========== 1 failed, 183 passed, 2 deselected, 1 warning in 37.69s ============</pre>

home-assistant-custom-components.opendisplay
<pre>1 snapshot failed.
=========================== short test summary info ============================
FAILED tests/test_diagnostics.py::test_diagnostics - AssertionError: assert [+ received] == [- snapshot]
FAILED tests/test_services.py::test_upload_image_remote_url - TypeError: tone must be a number from 0.0 to 1.0, got &#x27;auto&#x27;
FAILED tests/test_services.py::test_upload_image_ble_error - TypeError: tone must be a number from 0.0 to 1.0, got &#x27;auto&#x27;
FAILED tests/test_services.py::test_upload_image_entity_snapshot[camera-camera.front_door] - TypeError: tone must be a number from 0.0 to 1.0, got &#x27;auto&#x27;
FAILED tests/test_services.py::test_upload_image_entity_snapshot[image-image.tag_content] - TypeError: tone must be a number from 0.0 to 1.0, got &#x27;auto&#x27;
FAILED tests/test_services.py::test_upload_image_cancels_previous_task - TypeError: tone must be a number from 0.0 to 1.0, got &#x27;auto&#x27;
FAILED tests/test_services.py::test_upload_image_with_encryption_key - TypeError: tone must be a number from 0.0 to 1.0, got &#x27;auto&#x27;
FAILED tests/test_services.py::test_upload_image_auth_error[exception0] - TypeError: tone must be a number from 0.0 to 1.0, got &#x27;auto&#x27;
FAILED tests/test_services.py::test_upload_image_auth_error[exception1] - TypeError: tone must be a number from 0.0 to 1.0, got &#x27;auto&#x27;
FAILED tests/test_services.py::test_upload_image_invalid_encryption_key_format - TypeError: tone must be a number from 0.0 to 1.0, got &#x27;auto&#x27;
FAILED tests/test_services.py::test_drawcustom_renders_and_uploads - TypeError: tone must be a number from 0.0 to 1.0, got &#x27;auto&#x27;
FAILED tests/test_services.py::test_upload_image_refine_dithering[default_off] - TypeError: tone must be a number from 0.0 to 1.0, got &#x27;auto&#x27;
FAILED tests/test_services.py::test_upload_image_refine_dithering[enabled] - TypeError: tone must be a number from 0.0 to 1.0, got &#x27;auto&#x27;
FAILED tests/test_services.py::test_drawcustom_refine_dithering[default_off] - TypeError: tone must be a number from 0.0 to 1.0, got &#x27;auto&#x27;
FAILED tests/test_services.py::test_drawcustom_refine_dithering[enabled] - TypeError: tone must be a number from 0.0 to 1.0, got &#x27;auto&#x27;
FAILED tests/test_services.py::test_drawcustom_reports_every_failed_target - TypeError: tone must be a number from 0.0 to 1.0, got &#x27;auto&#x27;
FAILED tests/test_services.py::test_drawcustom_transposes_the_canvas_for_a_rotated_panel - TypeError: tone must be a number from 0.0 to 1.0, got &#x27;auto&#x27;
==== 17 failed, 226 passed, 2 deselected, 248 warnings in 218.69s (0:03:38) ====</pre>

home-assistant-custom-components.yandex-station
<pre>  /nix/store/4lh7n4p4m868ngllaw2j0brb7jynj20y-homeassistant-2026.12.4/lib/python3.14/site-packages/homeassistant/components/http/server.py:249: DeprecationWarning: Inheritance class HomeAssistantApplication from web.Application is discouraged
    class HomeAssistantApplication(web.Application):

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_climate.py::test_thermostat_remote_rf - AssertionError: assert {&lt;ClimateEnti...TURN_ON: 393&gt;} == {&#x27;current_tem...иц...
FAILED tests/test_climate.py::test_thermostat_haier - AssertionError: assert {&lt;ClimateEnti...TURN_ON: 393&gt;} == {&#x27;current_tem...иц...
FAILED tests/test_climate.py::test_thermostat_tion - AssertionError: assert {&lt;ClimateEnti...TURN_ON: 393&gt;} == {&#x27;current_tem...ти...
FAILED tests/test_climate.py::test_thermostat_ecto - AssertionError: assert {&lt;ClimateEnti...TURN_ON: 401&gt;} == {&#x27;current_tem...em...
FAILED tests/test_climate.py::test_thermostat_heat - AssertionError: assert {&lt;ClimateEnti...TURN_ON: 401&gt;} == {&#x27;current_tem...em...
FAILED tests/test_climate.py::test_thermostat_aqara - AssertionError: assert {&lt;ClimateEnti...TURN_ON: 385&gt;} == {&#x27;current_tem...em...
FAILED tests/test_climate.py::test_thermostat_viaomi - AssertionError: assert {&lt;ClimateEnti...TURN_ON: 401&gt;} == {&#x27;current_tem...em...
FAILED tests/test_climate.py::test_purifier_ballu - AssertionError: assert {&lt;ClimateEnti...TURN_ON: 409&gt;} == {&#x27;current_tem...&#x27;Б...
FAILED tests/test_climate.py::test_purifier_xiaomi - AssertionError: assert {&lt;ClimateEnti...TURN_ON: 384&gt;} == {&#x27;current_hum... &#x27;...
FAILED tests/test_climate.py::test_thermostat_ballu - AssertionError: assert {&lt;ClimateEnti...TURN_ON: 401&gt;} == {&#x27;current_tem...em...
FAILED tests/test_climate.py::test_elari - AssertionError: assert {&lt;ClimateEnti...TURN_ON: 385&gt;} == {&#x27;current_tem...em...
FAILED tests/test_climate.py::test_rusclimate - AssertionError: assert {&lt;ClimateEnti...TURN_ON: 401&gt;} == {&#x27;current_tem...em...
FAILED tests/test_water_heater.py::test_polaris - AssertionError: assert {&lt;WaterHeater...TION_MODE: 3&gt;} == {&#x27;min_temp&#x27;: ...ur...
FAILED tests/test_water_heater.py::test_tuya - AssertionError: assert {&lt;WaterHeater...TION_MODE: 2&gt;} == {&#x27;current_tem...p&#x27;...
=================== 14 failed, 43 passed, 1 warning in 3.34s ===================</pre>

home-assistant-custom-components.hcl_lighting
<pre>FAILED tests/test_lifecycle.py::test_rm_b30_busy_light_gets_no_second_command_after_reload - AssertionError: assert False is True
FAILED tests/test_lifecycle.py::test_rm_b30_switched_on_while_the_old_command_runs - AssertionError: assert False is True
FAILED tests/test_lifecycle.py::test_rm_b30_late_answer_after_reload_is_no_manual_control - AssertionError: assert False is True
FAILED tests/test_lifecycle.py::test_rm_t14_fast_mode_command_with_context_of_a_reloaded_instance - AssertionError: assert False is True
FAILED tests/test_lifecycle.py::test_rm_b37_setup_does_not_wait_for_light_commands - AssertionError: the first update must send at once (RM-B22)
FAILED tests/test_lifecycle.py::test_rm_b22_reload_takes_the_light_back_at_once - assert False
FAILED tests/test_lifecycle.py::test_b06_override_survives_entry_reload - AttributeError: &#x27;MockConfigEntry&#x27; object has no attribute &#x27;runtime_data&#x27;
FAILED tests/test_manual_control_detection.py::test_a01_turn_on_values_default_and_option - AttributeError: &#x27;MockConfigEntry&#x27; object has no attribute &#x27;runtime_data&#x27;
FAILED tests/test_manual_control_lifecycle.py::test_a06_timeout_option_and_never - AttributeError: &#x27;MockConfigEntry&#x27; object has no attribute &#x27;runtime_data&#x27;
FAILED tests/test_manual_control_lifecycle.py::test_rm_b24_persisted_manual_control_survives_the_restart[None] - assert False
FAILED tests/test_manual_control_lifecycle.py::test_rm_b24_persisted_manual_control_survives_the_restart[unavailable] - assert False
FAILED tests/test_manual_control_lifecycle.py::test_rm_b24_persisted_manual_control_survives_the_restart[unknown] - assert False
FAILED tests/test_scenarios.py::test_a07_timed_scenario_restored[20-relax] - AssertionError: assert &#x27;auto&#x27; == &#x27;relax&#x27;
FAILED tests/test_scenarios.py::test_rm_t27_scenario_is_restored_once_for_controller_and_select[until1-relax-True] - AssertionError: assert &#x27;auto&#x27; == &#x27;relax&#x27;
FAILED tests/test_scenarios.py::test_rm_t27_scenario_is_restored_once_for_controller_and_select[None-relax-False] - AssertionError: assert &#x27;auto&#x27; == &#x27;relax&#x27;
FAILED tests/test_scenarios.py::test_rm_t27_scenario_is_restored_once_for_controller_and_select[12345-relax-False] - AssertionError: assert &#x27;auto&#x27; == &#x27;relax&#x27;
FAILED tests/test_scenarios.py::test_rm_t27_scenario_is_restored_once_for_controller_and_select[not a time-relax-False] - AssertionError: assert &#x27;auto&#x27; == &#x27;relax&#x27;
FAILED tests/test_scenarios.py::test_a18_restore_after_reload_is_no_scenario_change - assert False
FAILED tests/test_targets.py::test_b11_group_loaded_after_startup_is_expanded - assert False
===== 34 failed, 586 passed, 1 skipped, 336 warnings in 161.17s (0:02:41) ======</pre>

home-assistant-custom-components.spook
<pre>tests/frontend/test_browser_tab.py::test_an_uploaded_icon_is_the_icon_of_the_app
  /nix/store/4lh7n4p4m868ngllaw2j0brb7jynj20y-homeassistant-2026.12.4/lib/python3.14/site-packages/homeassistant/components/http/auth.py:147: NotAppKeyWarning: It is recommended to use web.RequestKey instances for keys.
  https://docs.aiohttp.org/en/stable/web_advanced.html#request-s-storage
    request[KEY_HASS_USER] = refresh_token.user

tests/ectoplasms/lovelace/repairs/test_hacsfiles_is_local_community.py::test_hacsfiles_and_local_community_serve_the_same_file
tests/ectoplasms/http/services/test_unban_ip.py::test_a_request_from_the_address_is_let_in_again
tests/ectoplasms/spook/test_settings_websocket.py::test_an_administrator_sets_a_browser_tab_title_and_icon
tests/frontend/test_browser_tab.py::test_an_uploaded_icon_is_the_icon_of_the_app
  /nix/store/4lh7n4p4m868ngllaw2j0brb7jynj20y-homeassistant-2026.12.4/lib/python3.14/site-packages/homeassistant/components/http/auth.py:148: NotAppKeyWarning: It is recommended to use web.RequestKey instances for keys.
  https://docs.aiohttp.org/en/stable/web_advanced.html#request-s-storage
    request[KEY_HASS_REFRESH_TOKEN_ID] = refresh_token.id

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
342 snapshots passed.
=========================== short test summary info ============================
FAILED tests/xray/links/test_hue.py::test_aiohue_is_the_one_home_assistant_runs - AssertionError: Home Assistant moved to another aiohue: check X-ray&#x27;s Hue r...
FAILED tests/xray/links/test_zwave_js.py::test_the_library_is_the_one_home_assistant_runs - AssertionError: Home Assistant moved to another zwave-js-server-python: che...
= 2 failed, 46037 passed, 2 skipped, 1 xfailed, 2980 warnings in 445.25s (0:07:25) =</pre>
