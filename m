From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appimage-run: init
Date: Thu, 14 Jun 2018 21:44:54 +0000
Message-ID: <41762.c397448167@nixpkgs.nixlore.dev>
In-Reply-To: <41762@nixpkgs.nixlore.dev>
References: <41762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41762#issuecomment-397448167
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure how common this is among AppImage files but apparently the one for https://moo.do wants gtk3, adding that was useful.

Although now getting an error that appears to be from electron -- which tells me everything I wanted to know about this AppImage anyway (I was wondering if it was a wrapper for the web interface or an actual program haha).

Anyway might be worth adding gtk3 deps too, especially since they're the "norm" these days.  Steam apps probably use a lot less GTK :).

For the curious:
```
module.js:545
    throw err;
    ^

Error: Cannot find module '/tmp/tmp.0ZAiHnYRdi/squashfs-root/resources/electron.asar/browser/init.js'
    at Function.Module._resolveFilename (module.js:543:15)
    at Function.Module._load (module.js:473:25)
    at Function.Module.runMain (module.js:683:10)
    at startup (bootstrap_node.js:196:16)
    at bootstrap_node.js:622:3
```
-----

Seems to work with the latest Cutter appimage! \o/

https://github.com/radareorg/cutter/releases/download/v1.4/Cutter-v1.4-x86_64.AppImage

Hmm well it launches but has problems opening files:
```
Setting r2 prefix = "/tmp/tmp.yWsn4FtF6H/squashfs-root/usr"  for AppImage.
Setting PYTHONHOME = "/tmp/tmp.yWsn4FtF6H/squashfs-root/usr"  for AppImage.
PYTHONHOME = "/tmp/tmp.yWsn4FtF6H/squashfs-root/usr"
Exception in thread Thread-1:
Traceback (most recent call last):
  File "/tmp/tmp.yWsn4FtF6H/squashfs-root/usr/lib/python3.6/threading.py", line 916, in _bootstrap_inner
    self.run()
  File "/tmp/tmp.yWsn4FtF6H/squashfs-root/usr/lib/python3.6/threading.py", line 864, in run
    self._target(*self._args, **self._kwargs)
  File "cutter_jupyter.py", line 124, in start_jupyter_async
  File "<decorator-gen-7>", line 2, in initialize
  File "/tmp/tmp.yWsn4FtF6H/squashfs-root/usr/lib/python3.6/site-packages/traitlets/config/application.py", line 87, in catch_config_error
    return method(app, *args, **kwargs)
  File "/tmp/tmp.yWsn4FtF6H/squashfs-root/usr/lib/python3.6/site-packages/notebook/notebookapp.py", line 1507, in initialize
    self.init_webapp()
  File "/tmp/tmp.yWsn4FtF6H/squashfs-root/usr/lib/python3.6/site-packages/notebook/notebookapp.py", line 1270, in init_webapp
    self.jinja_environment_options
  File "/tmp/tmp.yWsn4FtF6H/squashfs-root/usr/lib/python3.6/site-packages/notebook/notebookapp.py", line 156, in __init__
    default_url, settings_overrides, jinja_env_options)
  File "/tmp/tmp.yWsn4FtF6H/squashfs-root/usr/lib/python3.6/site-packages/notebook/notebookapp.py", line 179, in init_settings
    sys_info = get_sys_info()
  File "/tmp/tmp.yWsn4FtF6H/squashfs-root/usr/lib/python3.6/site-packages/notebook/_sysinfo.py", line 98, in get_sys_info
    return pkg_info(path)
  File "/tmp/tmp.yWsn4FtF6H/squashfs-root/usr/lib/python3.6/site-packages/notebook/_sysinfo.py", line 89, in pkg_info
    platform=platform.platform(),
  File "/tmp/tmp.yWsn4FtF6H/squashfs-root/usr/lib/python3.6/platform.py", line 1360, in platform
    libcname, libcversion = libc_ver(sys.executable)
  File "/tmp/tmp.yWsn4FtF6H/squashfs-root/usr/lib/python3.6/platform.py", line 169, in libc_ver
    with open(executable, 'rb') as f:
IsADirectoryError: [Errno 21] Is a directory: '/tmp/tmp.yWsn4FtF6H/squashfs-root'
```
It's quite possible neither of these are representative of general AppImage behavior, in fact I originally came to comment that this seems good to merge and we can improve as we go :).
