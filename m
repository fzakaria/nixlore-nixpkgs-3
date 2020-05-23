From: "paperdigits" <paperdigits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package displaycal broken in 20.03
Date: Sat, 23 May 2020 02:07:22 +0000
Message-ID: <88226.c632969675@nixpkgs.nixlore.dev>
In-Reply-To: <88226@nixpkgs.nixlore.dev>
References: <88226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88226#issuecomment-632969675
X-GitHub-Login: paperdigits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can get the package to build now, but it doesn't run:
```
./result/bin/displaycal
XDG: [Errno 2] No translation file found for domain: xdg-user-dirs
.displaycal-wrapped 3.8.9.3 2019-12-14T12:16:22.165507Z
debian buster/sid  x86_64
Python 2.7.18 (default, Apr 19 2020, 21:45:35) 
[GCC 9.3.0]
ImportError: No module named faulthandler
/nix/store/fqvv6iamw2f30bjgcr3b8j0gf257kcdm-python2.7-wxPython-3.0.2.0/lib/python2.7/site-packages/wx-3.0-gtk2/wx/_core.py:16629: UserWarning: wxPython/wxWidgets release number mismatch
wxPython 3.0.2.0 gtk2 (classic)
Encoding: ANSI_X3.4-1968
File system encoding: ANSI_X3.4-1968
Lockfile /home/micas/.config/DisplayCAL/DisplayCAL.lock
/nix/store/ilsbk9qxbsawdls23a1524b1q3hmja3h-displaycal-3.8.9.3/lib/python2.7/site-packages/DisplayCAL/edid.py:41: Warning: ImportError: No module named dbus
????????????????????????????????????????????????????????????????????????????????
? Traceback (most recent call last):                                           ?
?   File                                                                       ?
? "/nix/store/ilsbk9qxbsawdls23a1524b1q3hmja3h-displaycal-3.8.9.3/lib/python2.7/site-packages/DisplayCAL/main.py", ?
? line 451, in main                                                            ?
?     _main(module, name, applockfilename)                                     ?
?   File                                                                       ?
? "/nix/store/ilsbk9qxbsawdls23a1524b1q3hmja3h-displaycal-3.8.9.3/lib/python2.7/site-packages/DisplayCAL/main.py", ?
? line 436, in _main                                                           ?
?     from DisplayCAL import main                                              ?
?   File                                                                       ?
? "/nix/store/ilsbk9qxbsawdls23a1524b1q3hmja3h-displaycal-3.8.9.3/lib/python2.7/site-packages/DisplayCAL/DisplayCAL.py", ?
? line 76, in <module>                                                         ?
?     import colord                                                            ?
?   File                                                                       ?
? "/nix/store/ilsbk9qxbsawdls23a1524b1q3hmja3h-displaycal-3.8.9.3/lib/python2.7/site-packages/DisplayCAL/colord.py", ?
? line 27, in <module>                                                         ?
?     from util_dbus import DBusObject, DBusException, BUSTYPE_SYSTEM          ?
?   File                                                                       ?
? "/nix/store/ilsbk9qxbsawdls23a1524b1q3hmja3h-displaycal-3.8.9.3/lib/python2.7/site-packages/DisplayCAL/util_dbus.py", ?
? line 16, in <module>                                                         ?
?     import dbus                                                              ?
? ImportError: No module named dbus                                            ?
????????????????????????????????????????????????????????????????????????????????

(.displaycal-wrapped:18730): Gtk-WARNING **: 18:08:58.757: Unable to locate theme engine in module_path: "adwaita",
Exiting .displaycal-wrapped
Ran application exit handlers
```
