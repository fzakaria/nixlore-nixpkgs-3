From: "michelk" <michelk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: fix standalone python programs
Date: Tue, 25 Aug 2015 07:09:43 +0000
Message-ID: <9423.c134506156@nixpkgs.nixlore.dev>
In-Reply-To: <9423@nixpkgs.nixlore.dev>
References: <9423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9423#issuecomment-134506156
X-GitHub-Login: michelk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess `QGIS` could be fixed in a similar way. Currently, when starting `QGIS`, I get
```
Traceback (most recent call last):
  File "/nix/store/8hg8mmi8lb05a673jmv4dfs24hmfrwcs-gdal-2.0.0/lib/python2.7/site-packages/site.py", line 75, in <module>
    __boot()
  File "/nix/store/8hg8mmi8lb05a673jmv4dfs24hmfrwcs-gdal-2.0.0/lib/python2.7/site-packages/site.py", line 35, in __boot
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
With the `nix-shell`-[trick](#9386), it works.
