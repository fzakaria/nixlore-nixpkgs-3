From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: khal-0.10.1 fails to build
Date: Sun, 05 Jan 2020 16:51:44 +0000
Message-ID: <76989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76989
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Using the latest `nixos-unstable`, I get:
```
==================================== ERRORS ====================================
_______________ ERROR collecting tests/ui/test_calendarwidget.py _______________
tests/ui/test_calendarwidget.py:4: in <module>
    from khal.ui.calendarwidget import CalendarWidget
khal/ui/__init__.py:28: in <module>
    import urwid
/nix/store/i4zw0s77xabi3pwznshz8vv3br7a1qdy-python3.7-urwid-2.1.0/lib/python3.7/site-packages/urwid/__init__.py:26: in <module>
    from urwid.widget import (FLOW, BOX, FIXED, LEFT, RIGHT, CENTER, TOP, MIDDLE,
/nix/store/i4zw0s77xabi3pwznshz8vv3br7a1qdy-python3.7-urwid-2.1.0/lib/python3.7/site-packages/urwid/widget.py:27: in <module>
    from urwid.util import (MetaSuper, decompose_tagmarkup, calc_width,
/nix/store/i4zw0s77xabi3pwznshz8vv3br7a1qdy-python3.7-urwid-2.1.0/lib/python3.7/site-packages/urwid/util.py:61: in <module>
    detected_encoding = detect_encoding()
/nix/store/i4zw0s77xabi3pwznshz8vv3br7a1qdy-python3.7-urwid-2.1.0/lib/python3.7/site-packages/urwid/util.py:58: in detect_encoding
    locale.setlocale(locale.LC_ALL, initial)
/nix/store/ga9kam5sgryz01frprfiy0b0kblmy1wi-python3-3.7.6/lib/python3.7/locale.py:608: in setlocale
    return _setlocale(category, locale)
E   locale.Error: unsupported locale setting
___________________ ERROR collecting tests/ui/test_editor.py ___________________
tests/ui/test_editor.py:4: in <module>
    from khal.ui.editor import RecurrenceEditor, StartEndEditor
khal/ui/__init__.py:28: in <module>
    import urwid
/nix/store/i4zw0s77xabi3pwznshz8vv3br7a1qdy-python3.7-urwid-2.1.0/lib/python3.7/site-packages/urwid/__init__.py:26: in <module>
    from urwid.widget import (FLOW, BOX, FIXED, LEFT, RIGHT, CENTER, TOP, MIDDLE,
/nix/store/i4zw0s77xabi3pwznshz8vv3br7a1qdy-python3.7-urwid-2.1.0/lib/python3.7/site-packages/urwid/widget.py:27: in <module>
    from urwid.util import (MetaSuper, decompose_tagmarkup, calc_width,
/nix/store/i4zw0s77xabi3pwznshz8vv3br7a1qdy-python3.7-urwid-2.1.0/lib/python3.7/site-packages/urwid/util.py:61: in <module>
    detected_encoding = detect_encoding()
/nix/store/i4zw0s77xabi3pwznshz8vv3br7a1qdy-python3.7-urwid-2.1.0/lib/python3.7/site-packages/urwid/util.py:58: in detect_encoding
    locale.setlocale(locale.LC_ALL, initial)
/nix/store/ga9kam5sgryz01frprfiy0b0kblmy1wi-python3-3.7.6/lib/python3.7/locale.py:608: in setlocale
    return _setlocale(category, locale)
E   locale.Error: unsupported locale setting
__________________ ERROR collecting tests/ui/test_widgets.py ___________________
tests/ui/test_widgets.py:1: in <module>
    from khal.ui.widgets import delete_last_word
khal/ui/__init__.py:28: in <module>
    import urwid
/nix/store/i4zw0s77xabi3pwznshz8vv3br7a1qdy-python3.7-urwid-2.1.0/lib/python3.7/site-packages/urwid/__init__.py:26: in <module>
    from urwid.widget import (FLOW, BOX, FIXED, LEFT, RIGHT, CENTER, TOP, MIDDLE,
/nix/store/i4zw0s77xabi3pwznshz8vv3br7a1qdy-python3.7-urwid-2.1.0/lib/python3.7/site-packages/urwid/widget.py:27: in <module>
    from urwid.util import (MetaSuper, decompose_tagmarkup, calc_width,
/nix/store/i4zw0s77xabi3pwznshz8vv3br7a1qdy-python3.7-urwid-2.1.0/lib/python3.7/site-packages/urwid/util.py:61: in <module>
    detected_encoding = detect_encoding()
/nix/store/i4zw0s77xabi3pwznshz8vv3br7a1qdy-python3.7-urwid-2.1.0/lib/python3.7/site-packages/urwid/util.py:58: in detect_encoding
    locale.setlocale(locale.LC_ALL, initial)
/nix/store/ga9kam5sgryz01frprfiy0b0kblmy1wi-python3-3.7.6/lib/python3.7/locale.py:608: in setlocale
    return _setlocale(category, locale)

E   locale.Error: unsupported locale setting
!!!!!!!!!!!!!!!!!!! Interrupted: 3 errors during collection !!!!!!!!!!!!!!!!!!!!
============================== 3 errors in 2.67s ===============================
builder for '/nix/store/xz21hav44vk4bdv0ph8lrk748i7x0cfr-khal-0.10.1.drv' failed with exit code 2
```
**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.90, NixOS, 20.03pre206201.00915dcb631 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(philipp): `""`
 - channels(root): `""`
 - nixpkgs: `/nix/store/cvrz6l3wsjkwl69mg3abfvyfrxgnlyq8-source`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - khal
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76989
