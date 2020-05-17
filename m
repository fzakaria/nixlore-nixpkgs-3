From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpra: fix #85694
Date: Sun, 17 May 2020 09:23:32 +0000
Message-ID: <87985.c629768278@nixpkgs.nixlore.dev>
In-Reply-To: <87985@nixpkgs.nixlore.dev>
References: <87985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87985#issuecomment-629768278
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Previously we had to use:
>
> ```
>  xpra start --daemon=no --fake-xinerama=no :100
> ```
>
> I'm assuming after this PR, disabling fake-xinerama is no longer supposed to be necessary?

Yes it is.
> I tried to test this but getting the following error:
>
> Steps:
>
> 1. xpra start :100
> 2. DISPLAY=:100 konsole
> 3. xpra attach :100
>
> clientside:
>
> ```
> 2020-05-16 17:46:00,551 Error: cannot access the list of printers
> 2020-05-16 17:46:00,552  failed to connect to server
> 2020-05-16 17:46:01,571 Warning: server connection failure:
> 2020-05-16 17:46:01,571  server error
> 2020-05-16 17:46:01,571  error accepting new connection
> ```
>
> serverside
>
> ```
> 2020-05-16 17:45:30,357 Error during threaded setup of <class 'xpra.server.mixins.child_command_server.ChildCommandServer'>
> Traceback (most recent call last):
>   File "/nix/store/yb8as201yjn4vcbpcl7x704qp96bx6k4-xpra-3.0.9/lib/python3.7/site-packages/xpra/server/server_base.py", line 170, in threaded_init
>     c.threaded_setup(self)
>   File "/nix/store/yb8as201yjn4vcbpcl7x704qp96bx6k4-xpra-3.0.9/lib/python3.7/site-packages/xpra/server/mixins/child_command_server.py", line 92, in threaded_setup
>     load_xdg_menu_data()
>   File "/nix/store/yb8as201yjn4vcbpcl7x704qp96bx6k4-xpra-3.0.9/lib/python3.7/site-packages/xpra/platform/xposix/xdg_helper.py", line 237, in load_xdg_menu_data
>     xdg_menu_data = do_load_xdg_menu_data()
>   File "/nix/store/yb8as201yjn4vcbpcl7x704qp96bx6k4-xpra-3.0.9/lib/python3.7/site-packages/xpra/platform/xposix/xdg_helper.py", line 268, in do_load_xdg_menu_data
>     menu = parse()
>   File "/nix/store/xqhbn34zxm7z27qpsfjk7y57kjqs9b3d-python3.7-pyxdg-0.26/lib/python3.7/site-packages/xdg/Menu.py", line 1128, in parse
>     return XMLMenuBuilder(debug).parse(filename)
>   File "/nix/store/xqhbn34zxm7z27qpsfjk7y57kjqs9b3d-python3.7-pyxdg-0.26/lib/python3.7/site-packages/xdg/Menu.py", line 637, in parse
>     self.post_parse(menu)
>   File "/nix/store/xqhbn34zxm7z27qpsfjk7y57kjqs9b3d-python3.7-pyxdg-0.26/lib/python3.7/site-packages/xdg/Menu.py", line 983, in post_parse
>     self.post_parse(submenu)
>   File "/nix/store/xqhbn34zxm7z27qpsfjk7y57kjqs9b3d-python3.7-pyxdg-0.26/lib/python3.7/site-packages/xdg/Menu.py", line 997, in post_parse
>     elif menuentry.Type == MenuEntry.TYPE_SYSTEM:
> AttributeError: 'MenuEntry' object has no attribute 'Type'
> 2020-05-16 17:45:30,373  uid=1000 (mjlbach), gid=100 (users)
> 2020-05-16 17:45:30,373  running with pid 12264 on Linux
> 2020-05-16 17:45:30,378  connected to X11 display :99 with 24 bit colors
> 2020-05-16 17:45:30,404 15.5GB of system memory
> 2020-05-16 17:45:59,410 New unix-domain connection received
> 2020-05-16 17:45:59,411  on '/run/user/1000/xpra/nixos-99'
> 2020-05-16 17:45:59,413 Handshake complete; enabling connection
> 2020-05-16 17:45:59,423  mmap is enabled using 256MB area in /run/user/1000/xpra/xpra.wv3t7g7i.mmap
> 2020-05-16 17:45:59,424 Python/GTK3 Linux x11 client version 3.0.9-r26127 64-bit
> 2020-05-16 17:45:59,424  connected from 'nixos' as 'mjlbach'
> 2020-05-16 17:45:59,479 setting key repeat rate from client: 600ms delay / 40ms interval
> 2020-05-16 17:45:59,480 setting keymap:
> The XKEYBOARD keymap compiler (xkbcomp) reports:
> > Warning:          Unsupported high keycode 372 for name <I372> ignored
> >                   X11 cannot support keycodes above 255.
> >                   This warning only shows for the first high keycode.
> Errors from xkbcomp are not fatal to the X server
> 2020-05-16 17:45:59,493 setting keyboard layout to 'us'
> The XKEYBOARD keymap compiler (xkbcomp) reports:
> > Warning:          Unsupported high keycode 372 for name <I372> ignored
> >                   X11 cannot support keycodes above 255.
> >                   This warning only shows for the first high keycode.
> Errors from xkbcomp are not fatal to the X server
> 2020-05-16 17:45:59,523  client root window size is 2560x1440 with 1 display:
> 2020-05-16 17:45:59,523   :0.0 (602x342 mm - DPI: 108x106) workarea: 2560x1331 at 0x24
> 2020-05-16 17:45:59,523     DEL DP-0 (598x336 mm - DPI: 108x108)
> 2020-05-16 17:45:59,544 server virtual display now set to 2560x1440
> 2020-05-16 17:45:59,558 Error: processing new connection from Protocol(unix-domain socket:/run/user/1000/xpra/nixos-99):
> 2020-05-16 17:45:59,559  'MenuEntry' object has no attribute 'Type'
> 2020-05-16 17:45:59,559 Disconnecting client /run/user/1000/xpra/nixos-99:
> 2020-05-16 17:45:59,559  server error (error accepting new connection)
> 2020-05-16 17:45:59,560 xpra client 1 disconnected.
> 2020-05-16 17:45:59,570 DPI set to 108 x 107
> 2020-05-16 17:46:00,357 New unix-domain connection received
> 2020-05-16 17:46:00,357  on '/run/user/1000/xpra/nixos-99'
> ```
Cannot reproduce. On my machine (under GNOME3) both xterm and konsole go through without any fatal errors. Looks like this is another bug entirely that you hit because this one is squashed. Without this patch, the client side crashes like has been reported previously:
```
2020-05-17 11:20:53,248 Error: cannot start the seamless server
Traceback (most recent call last):
  File "/nix/store/pl8vmzwd3bwrqaymm5i3vlam8ny1wjp7-xpra-3.0.9/lib/python3.7/site-packages/xpra/scripts/server.py", line 852, in do_run_server
    app.server_init()
  File "/nix/store/pl8vmzwd3bwrqaymm5i3vlam8ny1wjp7-xpra-3.0.9/lib/python3.7/site-packages/xpra/x11/server.py", line 223, in server_init
    X11ServerBase.server_init(self)
  File "/nix/store/pl8vmzwd3bwrqaymm5i3vlam8ny1wjp7-xpra-3.0.9/lib/python3.7/site-packages/xpra/x11/x11_server_core.py", line 106, in server_init
    self.x11_init()
  File "/nix/store/pl8vmzwd3bwrqaymm5i3vlam8ny1wjp7-xpra-3.0.9/lib/python3.7/site-packages/xpra/x11/server.py", line 246, in x11_init
    X11ServerBase.x11_init(self)
  File "/nix/store/pl8vmzwd3bwrqaymm5i3vlam8ny1wjp7-xpra-3.0.9/lib/python3.7/site-packages/xpra/x11/x11_server_core.py", line 129, in x11_init
    elif os.path.isabs(self.fake_xinerama):
  File "/nix/store/2dcsn57cgaxs92ha5swihrab0g3l2h6g-python3-3.7.7/lib/python3.7/posixpath.py", line 66, in isabs
    s = os.fspath(s)
TypeError: expected str, bytes or os.PathLike object, not NoneType
2020-05-17 11:20:53,250 expected str, bytes or os.PathLike object, not NoneType
```
