From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ical: 14.3.1 -> 14.6.0
Date: Sun, 13 Dec 2026 23:32:44 +0000
Message-ID: <602116.c7682651733@nixpkgs.nixlore.dev>
In-Reply-To: <602116@nixpkgs.nixlore.dev>
References: <602116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602116#issuecomment-7682651733
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213233244.vJvNmLTllQvAQM9veTOGV2MjPwRScEborF-COOOpS70@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 602116`
Commit: `715fdd0fe3784101381b41d9c189ce2ec03e89c6`

---
### `x86_64-linux`

  ❌ 6 packages failed to build:

- python314Packages.gcal-sync
- tests.home-assistant-components.google
- tests.home-assistant-components.husqvarna_automower
- tests.home-assistant-components.local_calendar
- tests.home-assistant-components.remote_calendar
- python313Packages.gcal-sync

  ✅ 8 packages built:

- python314Packages.aioautomower
- python314Packages.ical
- python314Packages.pyrainbird
- tests.home-assistant-components.local_todo
- tests.home-assistant-components.rainbird
- python313Packages.ical
- python313Packages.pyrainbird
- python313Packages.aioautomower

---

Error logs: `x86_64-linux`

python314Packages.gcal-sync
<pre>DEBUG    ical.types.date_time:date_time.py:60 DateTimeEncoder returned 2023-09-15 02:00:00+02:00
DEBUG    ical.types.data_types:data_types.py:124 Parsing field &#x27;rdate&#x27; with value &#x27;20231013T020000&#x27; as types [&lt;class &#x27;ical.types.period.Period&#x27;&gt;, &lt;class &#x27;datetime.datetime&#x27;&gt;, &lt;class &#x27;datetime.date&#x27;&gt;]
DEBUG    ical.types.data_types:data_types.py:170 Decoding &#x27;rdate&#x27; as type &#x27;&lt;class &#x27;ical.types.period.Period&#x27;&gt;&#x27;
DEBUG    ical.types.data_types:data_types.py:138 Unable to parse property value as type &lt;class &#x27;ical.types.period.Period&#x27;&gt;: Value does not contain a solidus: 20231013T020000
DEBUG    ical.types.data_types:data_types.py:170 Decoding &#x27;rdate&#x27; as type &#x27;&lt;class &#x27;datetime.datetime&#x27;&gt;&#x27;
DEBUG    ical.types.date_time:date_time.py:60 DateTimeEncoder returned 2023-10-13 02:00:00+02:00
DEBUG    ical.types.data_types:data_types.py:124 Parsing field &#x27;rdate&#x27; with value &#x27;20231110T010000&#x27; as types [&lt;class &#x27;ical.types.period.Period&#x27;&gt;, &lt;class &#x27;datetime.datetime&#x27;&gt;, &lt;class &#x27;datetime.date&#x27;&gt;]
DEBUG    ical.types.data_types:data_types.py:170 Decoding &#x27;rdate&#x27; as type &#x27;&lt;class &#x27;ical.types.period.Period&#x27;&gt;&#x27;
DEBUG    ical.types.data_types:data_types.py:138 Unable to parse property value as type &lt;class &#x27;ical.types.period.Period&#x27;&gt;: Value does not contain a solidus: 20231110T010000
DEBUG    ical.types.data_types:data_types.py:170 Decoding &#x27;rdate&#x27; as type &#x27;&lt;class &#x27;datetime.datetime&#x27;&gt;&#x27;
DEBUG    ical.types.date_time:date_time.py:60 DateTimeEncoder returned 2023-11-10 01:00:00+01:00
DEBUG    ical.types.data_types:data_types.py:124 Parsing field &#x27;rdate&#x27; with value &#x27;20231208T010000&#x27; as types [&lt;class &#x27;ical.types.period.Period&#x27;&gt;, &lt;class &#x27;datetime.datetime&#x27;&gt;, &lt;class &#x27;datetime.date&#x27;&gt;]
DEBUG    ical.types.data_types:data_types.py:170 Decoding &#x27;rdate&#x27; as type &#x27;&lt;class &#x27;ical.types.period.Period&#x27;&gt;&#x27;
DEBUG    ical.types.data_types:data_types.py:138 Unable to parse property value as type &lt;class &#x27;ical.types.period.Period&#x27;&gt;: Value does not contain a solidus: 20231208T010000
DEBUG    ical.types.data_types:data_types.py:170 Decoding &#x27;rdate&#x27; as type &#x27;&lt;class &#x27;datetime.datetime&#x27;&gt;&#x27;
DEBUG    ical.types.date_time:date_time.py:60 DateTimeEncoder returned 2023-12-08 01:00:00+01:00
=========================== short test summary info ============================
FAILED tests/test_model.py::test_event_timezone_comparison - AssertionError: assert not True
FAILED tests/test_timeline.py::test_invalid_rrule_until_spurious_date - assert [(datetime.da...2023, 12, 9))] == [(datetime.da...2023, 12, 9))]
======================== 2 failed, 271 passed in 3.02s =========================</pre>

tests.home-assistant-components.husqvarna_automower
<pre>2023-06-05 00:00:00.000 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1812 Registered new sensor.husqvarna_automower entity: sensor.garden_test_mower_1_number_of_collisions
2023-06-05 00:00:00.000 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1812 Registered new sensor.husqvarna_automower entity: sensor.garden_test_mower_1_total_drive_distance
2023-06-05 00:00:00.000 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1812 Registered new sensor.husqvarna_automower entity: sensor.garden_test_mower_1_uptime
2023-06-05 00:00:00.000 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1812 Registered new sensor.husqvarna_automower entity: sensor.garden_test_mower_1_next_start
2023-06-05 00:00:00.000 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1812 Registered new sensor.husqvarna_automower entity: sensor.garden_test_mower_1_error
2023-06-05 00:00:00.000 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1812 Registered new sensor.husqvarna_automower entity: sensor.garden_test_mower_1_restricted_reason
2023-06-05 00:00:00.000 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1812 Registered new sensor.husqvarna_automower entity: sensor.garden_test_mower_1_inactive_reason
2023-06-05 00:00:00.000 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1812 Registered new sensor.husqvarna_automower entity: sensor.garden_test_mower_1_work_area
2023-06-05 00:00:00.000 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1812 Registered new sensor.husqvarna_automower entity: sensor.garden_test_mower_1_remaining_charging_time
2023-06-05 00:00:00.000 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1812 Registered new sensor.husqvarna_automower entity: sensor.garden_test_mower_2_battery
2023-06-05 00:00:00.000 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1812 Registered new sensor.husqvarna_automower entity: sensor.garden_test_mower_2_mode
2023-06-05 00:00:00.000 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1812 Registered new sensor.husqvarna_automower entity: sensor.garden_test_mower_2_next_start
2023-06-05 00:00:00.000 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1812 Registered new sensor.husqvarna_automower entity: sensor.garden_test_mower_2_error
2023-06-05 00:00:00.000 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1812 Registered new sensor.husqvarna_automower entity: sensor.garden_test_mower_2_restricted_reason
2023-06-05 00:00:00.000 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1812 Registered new sensor.husqvarna_automower entity: sensor.garden_test_mower_2_remaining_charging_time
--------------------------- snapshot report summary ----------------------------
1 snapshot failed. 102 snapshots passed.
=========================== short test summary info ============================
FAILED tests/components/husqvarna_automower/test_calendar.py::test_calendar_snapshot[start_date0-end_date0] - AssertionError: assert [+ received] == [- snapshot]
======================== 1 failed, 99 passed in 41.73s =========================</pre>

tests.home-assistant-components.local_calendar
<pre>INFO:homeassistant.loader:Loaded http from homeassistant.components.http
INFO:homeassistant.setup:Setting up http
WARNING:aiohttp_fast_zlib:zlib_ng and isal are not available, falling back to zlib, performance will be degraded.
INFO:homeassistant.components.http.config:Using stable HTTP config
INFO:homeassistant.setup:Setting up file_upload
ERROR:homeassistant.components.local_calendar.config_flow:Error reading the calendar information: Calendar contents are not valid ICS format, see the detailed_error for more information
------------------------------ Captured log call -------------------------------
2026-12-13 23:30:43.908 INFO     SyncWorker_0 homeassistant.loader:loader.py:918 Loaded local_calendar from homeassistant.components.local_calendar
2026-12-13 23:30:43.909 INFO     SyncWorker_0 homeassistant.loader:loader.py:918 Loaded file_upload from homeassistant.components.file_upload
2026-12-13 23:30:43.911 INFO     SyncWorker_0 homeassistant.loader:loader.py:918 Loaded http from homeassistant.components.http
2026-12-13 23:30:43.913 INFO     MainThread homeassistant.setup:setup.py:530 Setting up http
2026-12-13 23:30:43.916 WARNING  MainThread aiohttp_fast_zlib:__init__.py:55 zlib_ng and isal are not available, falling back to zlib, performance will be degraded.
2026-12-13 23:30:43.917 INFO     MainThread homeassistant.components.http.config:config.py:298 Using stable HTTP config
2026-12-13 23:30:43.920 INFO     MainThread homeassistant.setup:setup.py:530 Setting up file_upload
2026-12-13 23:30:43.924 ERROR    SyncWorker_0 homeassistant.components.local_calendar.config_flow:config_flow.py:129 Error reading the calendar information: Calendar contents are not valid ICS format, see the detailed_error for more information
--------------------------- snapshot report summary ----------------------------
2 snapshots passed.
=========================== short test summary info ============================
FAILED tests/components/local_calendar/test_config_flow.py::test_form_import_ics - AssertionError: assert &lt;FlowResultType.FORM: &#x27;form&#x27;&gt; is &lt;FlowResultType.CRE...
======================== 1 failed, 60 passed in 11.17s =========================</pre>

tests.home-assistant-components.remote_calendar
<pre>INFO:homeassistant.loader:Loaded homeassistant from homeassistant.components.homeassistant
------------------------------ Captured log setup ------------------------------
2026-12-13 23:30:34.545 INFO     SyncWorker_0 homeassistant.loader:loader.py:918 Loaded homeassistant from homeassistant.components.homeassistant
----------------------------- Captured stderr call -----------------------------
INFO:homeassistant.loader:Loaded remote_calendar from homeassistant.components.remote_calendar
INFO:homeassistant.setup:Setting up remote_calendar
INFO:httpx2:HTTP Request: GET https://some.calendar.com/calendar.ics &quot;HTTP/1.1 200 OK&quot;
ERROR:homeassistant.components.remote_calendar.ics:The remote calendar feed contains invalid data: Calendar contents are not valid ICS format, see the detailed_error for more information
INFO:homeassistant.config_entries:Config entry &#x27;Mock Title&#x27; for remote_calendar integration not ready yet: The remote calendar feed contains invalid data. See the error log for additional details; Retrying in 5 seconds
------------------------------ Captured log call -------------------------------
2026-12-13 23:30:34.561 INFO     SyncWorker_0 homeassistant.loader:loader.py:918 Loaded remote_calendar from homeassistant.components.remote_calendar
2026-12-13 23:30:34.571 INFO     MainThread homeassistant.setup:setup.py:530 Setting up remote_calendar
2026-12-13 23:30:34.578 INFO     MainThread httpx2:_client.py:1923 HTTP Request: GET https://some.calendar.com/calendar.ics &quot;HTTP/1.1 200 OK&quot;
2026-12-13 23:30:34.580 ERROR    MainThread homeassistant.components.remote_calendar.ics:ics.py:42 The remote calendar feed contains invalid data: Calendar contents are not valid ICS format, see the detailed_error for more information
2026-12-13 23:30:34.580 INFO     MainThread homeassistant.config_entries:config_entries.py:848 Config entry &#x27;Mock Title&#x27; for remote_calendar integration not ready yet: The remote calendar feed contains invalid data. See the error log for additional details; Retrying in 5 seconds
--------------------------- snapshot report summary ----------------------------
3 snapshots passed.
=========================== short test summary info ============================
FAILED tests/components/remote_calendar/test_calendar.py::test_empty_calendar - AttributeError: &#x27;NoneType&#x27; object has no attribute &#x27;app&#x27;
========================= 1 failed, 60 passed in 8.24s =========================</pre>

python313Packages.gcal-sync
<pre>DEBUG    ical.types.date_time:date_time.py:60 DateTimeEncoder returned 2023-09-15 02:00:00+02:00
DEBUG    ical.types.data_types:data_types.py:124 Parsing field &#x27;rdate&#x27; with value &#x27;20231013T020000&#x27; as types [&lt;class &#x27;ical.types.period.Period&#x27;&gt;, &lt;class &#x27;datetime.datetime&#x27;&gt;, &lt;class &#x27;datetime.date&#x27;&gt;]
DEBUG    ical.types.data_types:data_types.py:170 Decoding &#x27;rdate&#x27; as type &#x27;&lt;class &#x27;ical.types.period.Period&#x27;&gt;&#x27;
DEBUG    ical.types.data_types:data_types.py:138 Unable to parse property value as type &lt;class &#x27;ical.types.period.Period&#x27;&gt;: Value does not contain a solidus: 20231013T020000
DEBUG    ical.types.data_types:data_types.py:170 Decoding &#x27;rdate&#x27; as type &#x27;&lt;class &#x27;datetime.datetime&#x27;&gt;&#x27;
DEBUG    ical.types.date_time:date_time.py:60 DateTimeEncoder returned 2023-10-13 02:00:00+02:00
DEBUG    ical.types.data_types:data_types.py:124 Parsing field &#x27;rdate&#x27; with value &#x27;20231110T010000&#x27; as types [&lt;class &#x27;ical.types.period.Period&#x27;&gt;, &lt;class &#x27;datetime.datetime&#x27;&gt;, &lt;class &#x27;datetime.date&#x27;&gt;]
DEBUG    ical.types.data_types:data_types.py:170 Decoding &#x27;rdate&#x27; as type &#x27;&lt;class &#x27;ical.types.period.Period&#x27;&gt;&#x27;
DEBUG    ical.types.data_types:data_types.py:138 Unable to parse property value as type &lt;class &#x27;ical.types.period.Period&#x27;&gt;: Value does not contain a solidus: 20231110T010000
DEBUG    ical.types.data_types:data_types.py:170 Decoding &#x27;rdate&#x27; as type &#x27;&lt;class &#x27;datetime.datetime&#x27;&gt;&#x27;
DEBUG    ical.types.date_time:date_time.py:60 DateTimeEncoder returned 2023-11-10 01:00:00+01:00
DEBUG    ical.types.data_types:data_types.py:124 Parsing field &#x27;rdate&#x27; with value &#x27;20231208T010000&#x27; as types [&lt;class &#x27;ical.types.period.Period&#x27;&gt;, &lt;class &#x27;datetime.datetime&#x27;&gt;, &lt;class &#x27;datetime.date&#x27;&gt;]
DEBUG    ical.types.data_types:data_types.py:170 Decoding &#x27;rdate&#x27; as type &#x27;&lt;class &#x27;ical.types.period.Period&#x27;&gt;&#x27;
DEBUG    ical.types.data_types:data_types.py:138 Unable to parse property value as type &lt;class &#x27;ical.types.period.Period&#x27;&gt;: Value does not contain a solidus: 20231208T010000
DEBUG    ical.types.data_types:data_types.py:170 Decoding &#x27;rdate&#x27; as type &#x27;&lt;class &#x27;datetime.datetime&#x27;&gt;&#x27;
DEBUG    ical.types.date_time:date_time.py:60 DateTimeEncoder returned 2023-12-08 01:00:00+01:00
=========================== short test summary info ============================
FAILED tests/test_model.py::test_event_timezone_comparison - AssertionError: assert not True
FAILED tests/test_timeline.py::test_invalid_rrule_until_spurious_date - assert [(datetime.da...2023, 12, 9))] == [(datetime.da...2023, 12, 9))]
======================== 2 failed, 271 passed in 3.53s =========================</pre>
