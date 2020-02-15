From: "AluisioASG" <AluisioASG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] r128gain: 0.9.3 -> 1.0.1
Date: Sat, 15 Feb 2020 03:00:52 +0000
Message-ID: <79924.c586546883@nixpkgs.nixlore.dev>
In-Reply-To: <79924@nixpkgs.nixlore.dev>
References: <79924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79924#issuecomment-586546883
X-GitHub-Login: AluisioASG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I'm unable to replicate that.

```
$ realpath result
/nix/store/gmfi2f3415k9xjppgn7rly5zzk0xsm2j-cozy-0.6.7

$ nix-store -q --tree result | grep mutagen
+---/nix/store/10bdsywv56bmkrljv3wa65516813qp2s-python3.7-mutagen-1.43.0
|   +---/nix/store/10bdsywv56bmkrljv3wa65516813qp2s-python3.7-mutagen-1.43.0 [...]
```

This is what I get when I run it on KDE for the first time and import a few files (with duplicated lines removed):
```
$ result/bin/cozy                                                                                                                                                                           

** (gst-plugin-scanner:11314): CRITICAL **: 23:37:25.344: Couldn't g_module_open libpython. Reason: /nix/store/g20g00saxyssz0ka1xcmcm31bfq6iq31-python3-3.7.6/lib/python3.7/config-3.7m-x86_64-linux-gnu/libpython3.7m.so: cannot open shared object file: No such file or directory

['/nix/store/gmfi2f3415k9xjppgn7rly5zzk0xsm2j-cozy-0.6.7/bin/.com.github.geigi.cozy-wrapped']
/nix/store/gmfi2f3415k9xjppgn7rly5zzk0xsm2j-cozy-0.6.7/bin/..com.github.geigi.cozy-wrapped-wrapped:60: PyGIDeprecationWarning: Since version 3.11, calling threads_init is no longer needed. See: https://wiki.gnome.org/PyGObject/Threading
  GObject.threads_init()
/nix/store/gmfi2f3415k9xjppgn7rly5zzk0xsm2j-cozy-0.6.7/bin/..com.github.geigi.cozy-wrapped-wrapped:71: DeprecationWarning: dist() and linux_distribution() functions are deprecated in Python 3.5
  log.info(platform.dist())
23:37:25 [MainThread  ] [main      ] [INFO ]  ('', '', '')
23:37:25 [MainThread  ] [main      ] [INFO ]  Starting up cozy 0.6.7
23:37:26 [MainThread  ] [ui        ] [INFO ]  Initialize main window
23:37:26 [Thread-2    ] [offline_ca] [INFO ]  Startet processing queue
23:37:26 [UpdateDataba] [importer  ] [INFO ]  Total import time: 0.0004296302795410156
23:37:26 [UpdateDataba] [offline_ca] [INFO ]  Startet processing queue

(.com.github.geigi.cozy-wrapped:11310): dconf-WARNING **: 23:37:49.711: failed to commit changes to dconf: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name ca.desrt.dconf was not provided by any .service files

23:37:52 [UpdateDataba] [importer  ] [INFO ]  Total import time: 3.0040740966796875e-05
23:37:52 [UpdateDataba] [offline_ca] [INFO ]  Startet processing queue
23:39:36 [UpdateDataba] [importer  ] [INFO ]  Total import time: 0.025415420532226562
23:39:36 [UpdateDataba] [offline_ca] [INFO ]  Startet processing queue
23:39:45 [UpdateDataba] [importer  ] [INFO ]  Total import time: 0.016440391540527344
23:39:46 [UpdateDataba] [offline_ca] [INFO ]  Startet processing queue
23:39:54 [MainThread  ] [player    ] [INFO ]  Closing.
23:39:59 [MainThread  ] [ui        ] [INFO ]  Closing.
23:39:59 [MainThread  ] [titlebar  ] [INFO ]  Closing.
23:39:59 [MainThread  ] [player    ] [INFO ]  Closing.
23:39:59 [MainThread  ] [db        ] [INFO ]  Closing.
23:39:59 [MainThread  ] [ui        ] [INFO ]  Closing app.
23:39:59 [MainThread  ] [ui        ] [INFO ]  App closed.
```

I can close it, reopen, and play a file with no issues.

I also tried erasing all data, running the pre-upgrade version (`/nix/store/zhn0y1l8w4bjr4zjw7d2rjrga2a72qaq-cozy-0.6.7`), and then running the post-upgrade version (seeing as it is database-related), but it worked all the same.
