From: "D01B0EB" <D01B0EB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Zim can't started: Failed running: /home/$username/zim
Date: Tue, 05 Jul 2016 06:16:21 +0000
Message-ID: <16716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16716
X-GitHub-Login: D01B0EB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

While starting the Zim throwed dialog `Failed running: /home/$username/zim`.
After close the dialog a window appeared:

```
This is zim 0.63
Platform: posix
Locale: en_US UTF-8
FS encoding: UTF-8
Python: (2, 7, 11, 'final', 0)
Gtk: (2, 24, 29)
Pygtk: (2, 24, 0)
Zim revision is:
  branch: zim-trunk
  revision: 765 jaap.karssenberg@gmail.com-20150613194828-pygsvbwdn2sefqhe
  date: 2015-06-13 21:48:28 +0200

======= Traceback =======
  File "/nix/store/ydp7lkqivnl6rp0qxk6bca354ric4rch-zim-0.63/lib/python2.7/site-packages/zim/main.py", line 446, in main
    obj.run()
  File "/nix/store/ydp7lkqivnl6rp0qxk6bca354ric4rch-zim-0.63/lib/python2.7/site-packages/zim/main.py", line 211, in run
    zim.ipc.start_server_if_not_running()
  File "/nix/store/ydp7lkqivnl6rp0qxk6bca354ric4rch-zim-0.63/lib/python2.7/site-packages/zim/ipc.py", line 283, in start_server_if_not_running
    raise AssertionError, 'Failed to start server (spawning)'
AssertionError: Failed to start server (spawning)
```
### Steps to reproduce

Just install and try to run.
## Technical details
- System: 16.03.923.9e959ce (Emu)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: "16.03.923.9e959ce"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16716
