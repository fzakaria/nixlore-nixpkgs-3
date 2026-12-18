From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.urwid: 4.0.11 -> 5.2.1
Date: Fri, 18 Dec 2026 20:53:39 +0000
Message-ID: <506794.c7853065613@nixpkgs.nixlore.dev>
In-Reply-To: <506794@nixpkgs.nixlore.dev>
References: <506794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506794#issuecomment-7853065613
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 506794`
Commit: `371afab404585d5a3df7f4fb21c379dbe171b36d`

---
### `x86_64-linux`

  ❌ 3 packages failed to build:

- khal
- python313Packages.python-fx
- world-wall-clock

  ✅ 44 packages built:

- hachoir (python314Packages.hachoir)
- mongoaudit
- arcanechat-tui
- pijuice (python314Packages.pijuice)
- pq-cli
- auto-cpufreq
- mitmproxy
- alot
- python313Packages.bpython
- python313Packages.hachoir
- python313Packages.recline
- python313Packages.term-image
- python313Packages.urwid
- python313Packages.urwid-readline
- python313Packages.urwid-satext
- python313Packages.urwidgets
- python313Packages.urwidtrees
- nomadnet
- python314Packages.nomadnet
- python314Packages.bpython
- python314Packages.pudb
- python314Packages.term-image
- python314Packages.urwid
- python314Packages.urwid-readline
- python314Packages.recline
- python314Packages.urwid-satext
- python314Packages.urwidgets
- python314Packages.urwidtrees
- s-tui
- sabnzbd
- stig
- todoman
- toot
- topydo
- python313Packages.pijuice
- trackma-curses
- urlscan
- python313Packages.pudb
- wikicurses
- vit
- upsies
- python313Packages.nomadnet
- scriv
- scli

---

Error logs: `x86_64-linux`

khal
<pre>                  ^^^^^^^^^^^^^^^^^^
E           KeyError: LayeredAttr(&#x27;edit focused&#x27;, &#x27;calendar focus&#x27;)

tests/ui/canvas_render.py:55: KeyError
=============================== warnings summary ===============================
tests/cli_test.py: 2 warnings
tests/controller_test.py: 3 warnings
tests/parse_datetime_test.py: 11 warnings
  /build/source/khal/parse_datetime.py:83: DeprecationWarning: Parsing dates involving a day of month without a year specified is ambiguous
  and fails to parse leap day. The default behavior will change in Python 3.15
  to either always raise an exception or to use a different default year (TBD).
  To avoid trouble, add a specific year to the input &amp; format.
  See https://github.com/python/cpython/issues/70647.
    dtstart_struct = strptime(dtstring, dateformat)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/ui/test_editor.py::test_popup - AttributeError: &#x27;CalendarWidget&#x27; object has no attribute &#x27;_wrapped_widget&#x27;
FAILED tests/ui/test_editor.py::test_convert_to_date - KeyError: LayeredAttr(&#x27;edit focused&#x27;, &#x27;calendar focus&#x27;)
= 2 failed, 331 passed, 5 deselected, 2 xfailed, 2 xpassed, 16 warnings in 14.47s =</pre>

python313Packages.python-fx
<pre>E   AttributeError: &#x27;ListBox&#x27; object has no attribute &#x27;get_focus&#x27;. Did you mean: &#x27;set_focus&#x27;?
=============================== warnings summary ===============================
tests/e2e_tests/test_cli.py::CliTest::test_start
  /build/source/tests/e2e_tests/test_cli.py:24: DeprecationWarning: &#x27;isolated_filesystem&#x27; is deprecated and will be removed in Click 9.0. Use &#x27;tempfile.TemporaryDirectory&#x27; or pytest&#x27;s &#x27;tmp_path&#x27; fixture with absolute paths instead.
    with runner.isolated_filesystem():

tests/e2e_tests/test_cli.py::CliTest::test_start
  /nix/store/2a5s52wj0fhmr8vkw135v14qpd82y2ln-python3.13-python-fx-0.4.0/lib/python3.13/site-packages/pyfx/app.py:281: DeprecationWarning: urwid.raw_display is moved to urwid.display.raw. Deprecated since urwid 2.4.0, will be removed in version 7.0.
    screen = urwid.raw_display.Screen(input=sys.stdin)

tests/intergration_tests/test_autocomplete.py::AutoCompleteIT_0_configs_basic_yml::test_autocomplete_cancel
  /nix/store/2a5s52wj0fhmr8vkw135v14qpd82y2ln-python3.13-python-fx-0.4.0/lib/python3.13/site-packages/pyfx/service/client.py:14: DeprecationWarning: There is no current event loop
    return asyncio.get_event_loop().run_until_complete(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/intergration_tests/test_autocomplete.py::AutoCompleteIT_0_configs_basic_yml::test_autocomplete_navigation - AttributeError: &#x27;ListBox&#x27; object has no attribute &#x27;get_focus&#x27;. Did you mean...
FAILED tests/intergration_tests/test_autocomplete.py::AutoCompleteIT_0_configs_basic_yml::test_autocomplete_pass_keypress - AttributeError: &#x27;ListBox&#x27; object has no attribute &#x27;get_focus&#x27;. Did you mean...
!!!!!!!!!!!!!!!!!!!!!!!!!! stopping after 2 failures !!!!!!!!!!!!!!!!!!!!!!!!!!!
=================== 2 failed, 4 passed, 3 warnings in 0.94s ====================</pre>

world-wall-clock
<pre>platform linux -- Python 3.14.10, pytest-9.1.1, pluggy-1.7.0
rootdir: /build/source
configfile: pyproject.toml
collected 0 items / 1 error

==================================== ERRORS ====================================
____________________ ERROR collecting tests/test_wwclock.py ____________________
ImportError while importing test module &#x27;/build/source/tests/test_wwclock.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/test_wwclock.py:11: in &lt;module&gt;
    import urwid.html_fragment
E   ModuleNotFoundError: No module named &#x27;urwid.html_fragment&#x27;
=========================== short test summary info ============================
ERROR tests/test_wwclock.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
=============================== 1 error in 0.62s ===============================</pre>
