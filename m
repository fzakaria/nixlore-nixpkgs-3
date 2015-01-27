From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Attempt at upgrading to redshift 1.10.
Date: Tue, 27 Jan 2015 22:26:21 +0000
Message-ID: <6008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6008
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This build works but running redshift-gtk fails with this message:

Traceback (most recent call last):
  File "/nix/store/dxjacmxvyv3nnnkzmc5yjflww0xddhsw-redshift-1.10/bin/.redshift-gtk-wrapped", line 26, in <module>
    from redshift_gtk.statusicon import run
  File "/nix/store/dxjacmxvyv3nnnkzmc5yjflww0xddhsw-redshift-1.10/lib/python3.4/site-packages/redshift_gtk/statusicon.py", line 30, in <module>
    import gettext
  File "/nix/store/mrnx02fglz1cqsnqqf916i58pbvh1x2d-python3-3.4.2/lib/python3.4/gettext.py", line 49, in <module>
    import locale, copy, io, os, re, struct, sys
  File "/nix/store/mrnx02fglz1cqsnqqf916i58pbvh1x2d-python3-3.4.2/lib/python3.4/locale.py", line 20, in <module>
    import functools
  File "/nix/store/mrnx02fglz1cqsnqqf916i58pbvh1x2d-python3-3.4.2/lib/python3.4/functools.py", line 22, in <module>
    from types import MappingProxyType
  File "/nix/store/dbmvgicplkk3grs8dc0s89ykyic1gi1b-pygobject-3.12.1/lib/python3.4/site-packages/gi/types.py", line 28, in <module>
    from ._constants import TYPE_INVALID
SystemError: Parent module '' not loaded, cannot perform relative import

If this problem can be fixed, this pull request would be useful.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6008
base-commit: 307064ceb512d700a2979b7850082036969cb0ae
