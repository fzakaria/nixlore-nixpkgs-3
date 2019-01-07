From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gsconnect: init at 20
Date: Mon, 07 Jan 2019 04:05:52 +0000
Message-ID: <47059.c451816191@nixpkgs.nixlore.dev>
In-Reply-To: <47059@nixpkgs.nixlore.dev>
References: <47059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47059#issuecomment-451816191
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@etu, apparently `nautilus-python` loads the scripts from `XDG_DATA_DIRS` so no need for change there (other than adding the `share/nautilus-python/extensions` directory to `pathsToLink`). The bigger issue is that the python library path is wrong. Maybe we need to build with meson instead of the broken m4 clutter.

```
Jan 07 03:22:34 nixos dbus-daemon[944]: [session uid=1000 pid=944] Successfully activated service 'org.gnome.Nautilus'
Jan 07 03:22:34 nixos .nautilus-wrapp[1400]: g_module_open libpython failed: /nix/store/4ag8gng51y7yw6nr3imwyppqfci3j643-python3-3.7.2/lib64/libpython3.7m.so.1.0: cannot open shared object file: No such file or directory
Jan 07 03:22:34 nixos .nautilus-wrapp[1400]: pygobject initialization failed
Jan 07 03:22:34 nixos .nautilus-wrapp[1400]: nautilus_python_init_python failed
Jan 07 03:22:34 nixos org.gnome.Nautilus[944]: ImportError: could not import gobject (error was: ImportError('/nix/store/gc2y0wx51is1dv4jcz1wshfklj3075rc-python3-3.7.2-env/lib/python3.7/site-packages/gi/_gi.cpython-37m-x86_64-linux-gnu.so: undefined symbol: PyExc_StopIteration'))
```

@andyholmes 20-rc2 seems to work fine in the VM, will need someone to test it with real device.
