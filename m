From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qutebrowser: update to git master
Date: Sat, 27 Jun 2015 23:35:14 +0000
Message-ID: <8536.c116165851@nixpkgs.nixlore.dev>
In-Reply-To: <8536@nixpkgs.nixlore.dev>
References: <8536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8536#issuecomment-116165851
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be working for me. Even without crashes (with new Qt, of course).

There is one minor problem:
```
WARNING: QIODevice::write: device not open
  File "/nix/store/fr10smc66xw87c35pk2c5rw7b8jkf8vf-qutebrowser-0.3-pre/lib/python3.4/site-packages/qutebrowser/utils/log.py", line 312, in qt_message_handler
    stack = ''.join(traceback.format_stack())
```
I’m not really sure what’s that about.

Also there is slightly more alarming this:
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
This has something to do with interoperation between Qt and gstreamer (by the way I think Qt in nixpkgs is build against legacy gstreamer-0.10, which is not particularly cool).

I believe neither is related to this update.
