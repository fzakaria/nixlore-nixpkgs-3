From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] r128gain: 0.9.3 -> 1.0.1
Date: Sat, 15 Feb 2020 02:16:34 +0000
Message-ID: <79924.r359297242@nixpkgs.nixlore.dev>
In-Reply-To: <79924@nixpkgs.nixlore.dev>
References: <79924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79924#pullrequestreview-359297242
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this also seems to cause a regression in cozy due to the mutagen bump:
before
```
# opens gui
```
after
```
$ ./results/cozy/bin/cozy

** (gst-plugin-scanner:12503): CRITICAL **: 18:09:50.844: Couldn't g_module_open libpython. Reason: /nix/store/g20g00saxyssz0ka1xcmcm31bfq6iq31-python3-3.7.6/lib/python3.7/config-3.7m-x86_64-linux-gnu/libpython3.7m.so: cannot open shared object file: No such file or directory

** (gst-plugin-scanner:12503): CRITICAL **: 18:09:50.849: Couldn't g_module_open libpython. Reason: /nix/store/g20g00saxyssz0ka1xcmcm31bfq6iq31-python3-3.7.6/lib/python3.7/config-3.7m-x86_64-linux-gnu/libpython3.7m.so: cannot open shared object file: No such file or directory

** (gst-plugin-scanner:12503): CRITICAL **: 18:09:50.851: Couldn't g_module_open libpython. Reason: /nix/store/g20g00saxyssz0ka1xcmcm31bfq6iq31-python3-3.7.6/lib/python3.7/config-3.7m-x86_64-linux-gnu/libpython3.7m.so: cannot open shared object file: No such file or directory

** (gst-plugin-scanner:12503): CRITICAL **: 18:09:50.852: Couldn't g_module_open libpython. Reason: /nix/store/g20g00saxyssz0ka1xcmcm31bfq6iq31-python3-3.7.6/lib/python3.7/config-3.7m-x86_64-linux-gnu/libpython3.7m.so: cannot open shared object file: No such file or directory
['/nix/store/gmfi2f3415k9xjppgn7rly5zzk0xsm2j-cozy-0.6.7/bin/.com.github.geigi.cozy-wrapped']
/nix/store/gmfi2f3415k9xjppgn7rly5zzk0xsm2j-cozy-0.6.7/bin/..com.github.geigi.cozy-wrapped-wrapped:60: PyGIDeprecationWarning: Since version 3.11, calling threads_init is no longer needed. See: https://wiki.gnome.org/PyGObject/Threading
  GObject.threads_init()
/nix/store/gmfi2f3415k9xjppgn7rly5zzk0xsm2j-cozy-0.6.7/bin/..com.github.geigi.cozy-wrapped-wrapped:71: DeprecationWarning: dist() and linux_distribution() functions are deprecated in Python 3.5
  log.info(platform.dist())
18:09:52 [MainThread  ] [main      ] [INFO ]  ('', '', '')
18:09:52 [MainThread  ] [main      ] [INFO ]  Starting up cozy 0.6.7
Traceback (most recent call last):
  File "/nix/store/gmfi2f3415k9xjppgn7rly5zzk0xsm2j-cozy-0.6.7/lib/python3.7/site-packages/cozy/db.py", line 390, in update_db
    next(c for c in db.get_columns("settings") if c.name == "version")
StopIteration

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/gmfi2f3415k9xjppgn7rly5zzk0xsm2j-cozy-0.6.7/bin/..com.github.geigi.cozy-wrapped-wrapped", line 74, in do_startup
    init_db()
  File "/nix/store/gmfi2f3415k9xjppgn7rly5zzk0xsm2j-cozy-0.6.7/lib/python3.7/site-packages/cozy/db.py", line 129, in init_db
    update_db()
  File "/nix/store/gmfi2f3415k9xjppgn7rly5zzk0xsm2j-cozy-0.6.7/lib/python3.7/site-packages/cozy/db.py", line 397, in update_db
    update_db_1()
  File "/nix/store/gmfi2f3415k9xjppgn7rly5zzk0xsm2j-cozy-0.6.7/lib/python3.7/site-packages/cozy/db.py", line 299, in update_db_1
    migrator.add_column('track', 'crc32', crc32),
  File "/nix/store/gk55vzpdqh8b090q7yipr7gr3qzdr3gv-python3.7-peewee-3.11.2/lib/python3.7/site-packages/playhouse/migrate.py", line 823, in migrate
    operation.run()
  File "/nix/store/gk55vzpdqh8b090q7yipr7gr3qzdr3gv-python3.7-peewee-3.11.2/lib/python3.7/site-packages/playhouse/migrate.py", line 160, in run
    self._handle_result(method(*self.args, **kwargs))
  File "/nix/store/gk55vzpdqh8b090q7yipr7gr3qzdr3gv-python3.7-peewee-3.11.2/lib/python3.7/site-packages/playhouse/migrate.py", line 154, in _handle_result
    self._handle_result(item)
  File "/nix/store/gk55vzpdqh8b090q7yipr7gr3qzdr3gv-python3.7-peewee-3.11.2/lib/python3.7/site-packages/playhouse/migrate.py", line 151, in _handle_result
    result.run()
  File "/nix/store/gk55vzpdqh8b090q7yipr7gr3qzdr3gv-python3.7-peewee-3.11.2/lib/python3.7/site-packages/playhouse/migrate.py", line 160, in run
    self._handle_result(method(*self.args, **kwargs))
  File "/nix/store/gk55vzpdqh8b090q7yipr7gr3qzdr3gv-python3.7-peewee-3.11.2/lib/python3.7/site-packages/playhouse/migrate.py", line 151, in _handle_result
    result.run()
  File "/nix/store/gk55vzpdqh8b090q7yipr7gr3qzdr3gv-python3.7-peewee-3.11.2/lib/python3.7/site-packages/playhouse/migrate.py", line 160, in run
    self._handle_result(method(*self.args, **kwargs))
  File "/nix/store/gk55vzpdqh8b090q7yipr7gr3qzdr3gv-python3.7-peewee-3.11.2/lib/python3.7/site-packages/playhouse/migrate.py", line 168, in inner
    return fn(self, *args, **kwargs)
  File "/nix/store/gk55vzpdqh8b090q7yipr7gr3qzdr3gv-python3.7-peewee-3.11.2/lib/python3.7/site-packages/playhouse/migrate.py", line 644, in _update_column
    (column_to_update, table))
ValueError: Column "version" does not exist on "settings"

(.com.github.geigi.cozy-wrapped:12480): GLib-GIO-CRITICAL **: 18:09:52.525: GApplication subclass '__main__+Application' failed to chain up on ::startup (from start of override function)
18:09:52 [MainThread  ] [ui        ] [INFO ]  Initialize main window
Traceback (most recent call last):
  File "/nix/store/gmfi2f3415k9xjppgn7rly5zzk0xsm2j-cozy-0.6.7/bin/..com.github.geigi.cozy-wrapped-wrapped", line 79, in do_activate
    self.ui.activate()
  File "/nix/store/gmfi2f3415k9xjppgn7rly5zzk0xsm2j-cozy-0.6.7/lib/python3.7/site-packages/cozy/ui.py", line 59, in activate
    self.__init_window()
  File "/nix/store/gmfi2f3415k9xjppgn7rly5zzk0xsm2j-cozy-0.6.7/lib/python3.7/site-packages/cozy/ui.py", line 128, in __init_window
    self.window = self.window_builder.get_object("app_window")
AttributeError: 'CozyUI' object has no attribute 'window_builder'

(.com.github.geigi.cozy-wrapped:12480): GLib-GIO-CRITICAL **: 18:09:52.527: GApplication subclass '__main__+Application' failed to chain up on ::shutdown (from end of override function)
```
