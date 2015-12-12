From: "davidar" <davidar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: weechat: ImportError: No module named _sysconfigdata_nd
Date: Sat, 12 Dec 2015 10:39:58 +0000
Message-ID: <11646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11646
X-GitHub-Login: davidar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having trouble running `weechat` on a standalone Nix install (on Debian):
``` sh
$ nix-env -i weechat
$ weechat
Traceback (most recent call last):
File "/nix/store/x3gfdavv38ghprna3z47grarwblgwb7f-python2.7-setuptools-18.2/lib/python2.7/site-packages/site.py", line 75, in <module>
  __boot()
File "/nix/store/x3gfdavv38ghprna3z47grarwblgwb7f-python2.7-setuptools-18.2/lib/python2.7/site-packages/site.py", line 35, in __boot
  imp.load_module('site',stream,path,descr)
File "/usr/lib/python2.7/site.py", line 563, in <module>
  main()
File "/usr/lib/python2.7/site.py", line 545, in main
  known_paths = addusersitepackages(known_paths)
File "/usr/lib/python2.7/site.py", line 272, in addusersitepackages
  user_site = getusersitepackages()
File "/usr/lib/python2.7/site.py", line 247, in getusersitepackages
  user_base = getuserbase() # this will also set USER_BASE
File "/usr/lib/python2.7/site.py", line 237, in getuserbase
  USER_BASE = get_config_var('userbase')
File "/usr/lib/python2.7/sysconfig.py", line 582, in get_config_var
  return get_config_vars().get(name)
File "/usr/lib/python2.7/sysconfig.py", line 528, in get_config_vars
  _init_posix(_CONFIG_VARS)
File "/usr/lib/python2.7/sysconfig.py", line 412, in _init_posix
  from _sysconfigdata import build_time_vars
File "/usr/lib/python2.7/_sysconfigdata.py", line 6, in <module>
  from _sysconfigdata_nd import *
ImportError: No module named _sysconfigdata_nd
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11646
