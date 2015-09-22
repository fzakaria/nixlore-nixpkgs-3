From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] qutebrowser: youtube support
Date: Tue, 22 Sep 2015 17:42:48 +0000
Message-ID: <10003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10003
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this patch, viewing any video (e.g. on youtube) fails with:
```
WARNING: defaultServiceProvider::requestService(): no service found for - "org.qt-project.qt.mediaplayer"
  File "/nix/store/g2chx7wlkndp0fg59i57xzdviw7ka5j1-qutebrowser-0.4.0/bin/.qutebrowser-wrapped", line 10, in <module>
    load_entry_point('qutebrowser==0.4.0', 'gui_scripts', 'qutebrowser')()
  File "/nix/store/g2chx7wlkndp0fg59i57xzdviw7ka5j1-qutebrowser-0.4.0/lib/python3.4/site-packages/qutebrowser/qutebrowser.py", line 149, in main
    return app.run(args)
  File "/nix/store/g2chx7wlkndp0fg59i57xzdviw7ka5j1-qutebrowser-0.4.0/lib/python3.4/site-packages/qutebrowser/app.py", line 109, in run
    ret = qt_mainloop()
  File "/nix/store/g2chx7wlkndp0fg59i57xzdviw7ka5j1-qutebrowser-0.4.0/lib/python3.4/site-packages/qutebrowser/app.py", line 119, in qt_mainloop
    return qApp.exec_()
  File "/nix/store/g2chx7wlkndp0fg59i57xzdviw7ka5j1-qutebrowser-0.4.0/lib/python3.4/site-packages/qutebrowser/utils/log.py", line 323, in qt_message_handler
    stack = ''.join(traceback.format_stack())
```
This is caused by two issues:
- The qt5.multimedia package doesn't contain the gstreamer mediaplayer plugin.  It is not built because the qt build requires pkg-config to find the gstreamer libraries.
- The gstreamer and qt plugins are not found at runtime by qutebrowser unless you correctly set the QT_PLUGIN_PATH and GST_PLUGIN_PATH environment variables.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10003
base-commit: 2a574cb526a6f4daf750b914d4469092d7a6c3e4
