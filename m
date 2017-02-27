From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] qutebrowser: 0.9.1 -> 0.10.0 [WIP]
Date: Mon, 27 Feb 2017 17:18:53 +0000
Message-ID: <23244.c282786859@nixpkgs.nixlore.dev>
In-Reply-To: <23244@nixpkgs.nixlore.dev>
References: <23244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23244#issuecomment-282786859
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Webengine seems to be broken with this version for some reason, I get the following error when trying to launch with `qutebrowser --backend webengine`:
```
17:14:44 CRITICAL: Could not find QtWebEngineProcess
  File "/nix/store/nd3xizpas6ghi6jgp6k9g8vara7cynxc-qutebrowser-0.10.0/bin/..qutebrowser-wrapped-wrapped", line 12, in <module>
    sys.exit(main())
  File "/nix/store/nd3xizpas6ghi6jgp6k9g8vara7cynxc-qutebrowser-0.10.0/lib/python3.5/site-packages/qutebrowser/qutebrowser.py", line 169, in main
    return app.run(args)
  File "/nix/store/nd3xizpas6ghi6jgp6k9g8vara7cynxc-qutebrowser-0.10.0/lib/python3.5/site-packages/qutebrowser/app.py", line 112, in run
    init(args, crash_handler)
  File "/nix/store/nd3xizpas6ghi6jgp6k9g8vara7cynxc-qutebrowser-0.10.0/lib/python3.5/site-packages/qutebrowser/app.py", line 139, in init
    _init_modules(args, crash_handler)
  File "/nix/store/nd3xizpas6ghi6jgp6k9g8vara7cynxc-qutebrowser-0.10.0/lib/python3.5/site-packages/qutebrowser/app.py", line 418, in _init_modules
    websettings.init(args)
  File "/nix/store/nd3xizpas6ghi6jgp6k9g8vara7cynxc-qutebrowser-0.10.0/lib/python3.5/site-packages/qutebrowser/config/websettings.py", line 266, in init
    from qutebrowser.browser.webengine import webenginesettings
  File "<frozen importlib._bootstrap>", line 1016, in _handle_fromlist
  File "<frozen importlib._bootstrap>", line 222, in _call_with_frames_removed
  File "<frozen importlib._bootstrap>", line 969, in _find_and_load
  File "<frozen importlib._bootstrap>", line 958, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 673, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 673, in exec_module
  File "<frozen importlib._bootstrap>", line 222, in _call_with_frames_removed
  File "/nix/store/nd3xizpas6ghi6jgp6k9g8vara7cynxc-qutebrowser-0.10.0/lib/python3.5/site-packages/qutebrowser/browser/webengine/webenginesettings.py", line 272, in <module>
    setter=setHttpCacheMaximumSize)
  File "/nix/store/nd3xizpas6ghi6jgp6k9g8vara7cynxc-qutebrowser-0.10.0/lib/python3.5/site-packages/qutebrowser/browser/webengine/webenginesettings.py", line 74, in __init__
    profile = QWebEngineProfile.defaultProfile()
  File "/nix/store/nd3xizpas6ghi6jgp6k9g8vara7cynxc-qutebrowser-0.10.0/lib/python3.5/site-packages/qutebrowser/utils/log.py", line 459, in qt_message_handler
    stack = '.join(traceback.format_stack())

[1]    11430 abort      qutebrowser --backend webengine
```
I can't figure out what's going on here, but previously with webengine all Google domains had SSL errors and refused to load (ref https://github.com/qutebrowser/qutebrowser/issues/2319).
