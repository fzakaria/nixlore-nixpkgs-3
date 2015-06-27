From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qutebrowser: get rid of warnings
Date: Sat, 27 Jun 2015 23:47:35 +0000
Message-ID: <8537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8537
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
WARNING: QIODevice::write: device not open
  File "/nix/store/fr10smc66xw87c35pk2c5rw7b8jkf8vf-qutebrowser-0.3-pre/lib/python3.4/site-packages/qutebrowser/utils/log.py", line 312, in qt_message_handler
    stack = ''.join(traceback.format_stack())
```
No ideas about this one.
```
WARNING: defaultServiceProvider::requestService(): no service found for - "org.qt-project.qt.mediaplayer"
  File "/nix/store/fr10smc66xw87c35pk2c5rw7b8jkf8vf-qutebrowser-0.3-pre/bin/.qutebrowser-wrapped", line 10, in <module>
    load_entry_point('qutebrowser==0.2.1', 'gui_scripts', 'qutebrowser')()
  File "/nix/store/fr10smc66xw87c35pk2c5rw7b8jkf8vf-qutebrowser-0.3-pre/lib/python3.4/site-packages/qutebrowser/qutebrowser.py", line 149, in main
    return app.run(args)
  File "/nix/store/fr10smc66xw87c35pk2c5rw7b8jkf8vf-qutebrowser-0.3-pre/lib/python3.4/site-packages/qutebrowser/app.py", line 117, in run
    ret = qt_mainloop()
  File "/nix/store/fr10smc66xw87c35pk2c5rw7b8jkf8vf-qutebrowser-0.3-pre/lib/python3.4/site-packages/qutebrowser/app.py", line 127, in qt_mainloop
    return qApp.exec_()
  File "/nix/store/fr10smc66xw87c35pk2c5rw7b8jkf8vf-qutebrowser-0.3-pre/lib/python3.4/site-packages/qutebrowser/utils/log.py", line 312, in qt_message_handler
    stack = ''.join(traceback.format_stack())
```
Probably has something to do with gstreamer and its Qt plugin.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8537
