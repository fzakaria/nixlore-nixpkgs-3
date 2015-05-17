From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] Fix: khal 0.4.0 does not work with python 3
Date: Sun, 17 May 2015 17:35:46 +0000
Message-ID: <7872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7872
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

khal 0.4.0 does not work with python 3, as the author [just told me](https://github.com/geier/khal/issues/197).

Unfortunately, I cannot build the derivation yet, because of:

```
[...]
building path(s) ‘/nix/store/4vrck309sczs7xx9hki4i5vr3y8hnwry-python2.7-khal-0.4.0’
unpacking sources
unpacking source archive /nix/store/g008v0w328n0chlmpysk34nxcjn4cq3j-v0.4.0.tar.gz
source root is khal-0.4.0
patching sources
configuring
building
wrote khal/version.py with version=0.4.0
running build
running build_py
creating build
creating build/lib
creating build/lib/khal
copying khal/version.py -> build/lib/khal
copying khal/terminal.py -> build/lib/khal
copying khal/log.py -> build/lib/khal
copying khal/exceptions.py -> build/lib/khal
copying khal/controllers.py -> build/lib/khal
copying khal/compat.py -> build/lib/khal
copying khal/cli.py -> build/lib/khal
copying khal/calendar_display.py -> build/lib/khal
copying khal/aux.py -> build/lib/khal
copying khal/__init__.py -> build/lib/khal
creating build/lib/khal/ui
copying khal/ui/widgets.py -> build/lib/khal/ui
copying khal/ui/startendeditor.py -> build/lib/khal/ui
copying khal/ui/base.py -> build/lib/khal/ui
copying khal/ui/__init__.py -> build/lib/khal/ui
creating build/lib/khal/khalendar
copying khal/khalendar/khalendar.py -> build/lib/khal/khalendar
copying khal/khalendar/exceptions.py -> build/lib/khal/khalendar
copying khal/khalendar/event.py -> build/lib/khal/khalendar
copying khal/khalendar/backend.py -> build/lib/khal/khalendar
copying khal/khalendar/aux.py -> build/lib/khal/khalendar
copying khal/khalendar/__init__.py -> build/lib/khal/khalendar
creating build/lib/khal/settings
copying khal/settings/utils.py -> build/lib/khal/settings
copying khal/settings/settings.py -> build/lib/khal/settings
copying khal/settings/exceptions.py -> build/lib/khal/settings
copying khal/settings/__init__.py -> build/lib/khal/settings
copying khal/settings/default.khal -> build/lib/khal/settings
copying khal/settings/khal.spec -> build/lib/khal/settings
running tests
wrote khal/version.py with version=0.4.0
running test
Searching for tzlocal>=1.0
Reading https://pypi.python.org/simple/tzlocal/
Download error on https://pypi.python.org/simple/tzlocal/: [Errno -2] Name or service not known -- Some packages may not be found!
Couldn't find index page for 'tzlocal' (maybe misspelled?)
Scanning index of all packages (this may take a while)
Reading https://pypi.python.org/simple/
Download error on https://pypi.python.org/simple/: [Errno -2] Name or service not known -- Some packages may not be found!
No local packages or download links found for tzlocal>=1.0
error: Could not find suitable distribution for Requirement.parse('tzlocal>=1.0')
builder for ‘/nix/store/xsbcz1hmgsbiszm48w4ngwsmcxg2z59j-python2.7-khal-0.4.0.drv’ failed with exit code 1
error: build of ‘/nix/store/xsbcz1hmgsbiszm48w4ngwsmcxg2z59j-python2.7-khal-0.4.0.drv’ failed
```

Pointers?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7872
base-commit: f26476f7d40d4449770c6d0668b6a371fb3b35e9
