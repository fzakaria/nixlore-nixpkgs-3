From: "Pitometsu" <Pitometsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wicd-curses not working
Date: Thu, 08 Oct 2015 09:33:18 +0000
Message-ID: <10281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10281
X-GitHub-Login: Pitometsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ wicd-curses
Traceback (most recent call last):
  File "/nix/store/aqcd9nzlpdkprbrv08wvjlbl6irr1xm8-wicd-1.7.2.4/share/curses/wicd-curses.py", line 1063, in <module>
    main()
  File "/nix/store/aqcd9nzlpdkprbrv08wvjlbl6irr1xm8-wicd-1.7.2.4/share/curses/wicd-curses.py", line 995, in main
    ui.run_wrapper(run)
  File "/nix/store/v8mzs7wfw9rnlhsayhkvkq0cq3ycj0sp-python2.7-urwid-1.3.0/lib/python2.7/site-packages/urwid/display_common.py", line 757, in run_wrapper
    return fn()
  File "/nix/store/aqcd9nzlpdkprbrv08wvjlbl6irr1xm8-wicd-1.7.2.4/share/curses/wicd-curses.py", line 88, in wrapper
    return func(*args, **kargs)
  File "/nix/store/aqcd9nzlpdkprbrv08wvjlbl6irr1xm8-wicd-1.7.2.4/share/curses/wicd-curses.py", line 1003, in run
    app = appGUI()
  File "/nix/store/aqcd9nzlpdkprbrv08wvjlbl6irr1xm8-wicd-1.7.2.4/share/curses/wicd-curses.py", line 591, in __init__
    self.update_status()
  File "/nix/store/aqcd9nzlpdkprbrv08wvjlbl6irr1xm8-wicd-1.7.2.4/share/curses/wicd-curses.py", line 88, in wrapper
    return func(*args, **kargs)
  File "/nix/store/aqcd9nzlpdkprbrv08wvjlbl6irr1xm8-wicd-1.7.2.4/share/curses/wicd-curses.py", line 734, in update_status
    self.set_status):
  File "/nix/store/aqcd9nzlpdkprbrv08wvjlbl6irr1xm8-wicd-1.7.2.4/share/curses/wicd-curses.py", line 88, in wrapper
    return func(*args, **kargs)
  File "/nix/store/aqcd9nzlpdkprbrv08wvjlbl6irr1xm8-wicd-1.7.2.4/share/curses/wicd-curses.py", line 161, in check_for_wireless
    ('$C', ip))
  File "/nix/store/aqcd9nzlpdkprbrv08wvjlbl6irr1xm8-wicd-1.7.2.4/share/curses/wicd-curses.py", line 781, in set_status
    self.update_ui()
  File "/nix/store/aqcd9nzlpdkprbrv08wvjlbl6irr1xm8-wicd-1.7.2.4/share/curses/wicd-curses.py", line 88, in wrapper
    return func(*args, **kargs)
  File "/nix/store/aqcd9nzlpdkprbrv08wvjlbl6irr1xm8-wicd-1.7.2.4/share/curses/wicd-curses.py", line 930, in update_ui
    input_data = ui.get_input_nonblocking()
AttributeError: 'Screen' object has no attribute 'get_input_nonblocking'
```
wicd-gtk work. Issue with pythod [already](https://bbs.archlinux.org/viewtopic.php?id=190578) has been [solved](https://technik.blogbasis.net/wicd-curses-fix-fuer-attributeerror-screen-object-no-attribute-get_input_nonblocking-04-12-2014) in [upsteream](http://wicd.sourceforge.net/development.php).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10281
