From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trash-cli: 0.12.9.14 -> 0.17.1.14
Date: Fri, 03 Mar 2017 19:58:21 +0000
Message-ID: <23421.c284054983@nixpkgs.nixlore.dev>
In-Reply-To: <23421@nixpkgs.nixlore.dev>
References: <23421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23421#issuecomment-284054983
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR! Unfortunately, at least the paths in `list_mount_points.py` still need to be patched:
```
$ ./result/bin/trash-list 
Traceback (most recent call last):
  File "/nix/store/klc595vf3zg3prd68814dxscis3ii5f1-trash-cli-0.17.1.14/bin/.trash-list-wrapped", line 6, in <module>
    sys.exit(main())
  File "/nix/store/klc595vf3zg3prd68814dxscis3ii5f1-trash-cli-0.17.1.14/lib/python3.5/site-packages/trashcli/cmds.py", line 51, in list
    ).run(*sys.argv)
  File "/nix/store/klc595vf3zg3prd68814dxscis3ii5f1-trash-cli-0.17.1.14/lib/python3.5/site-packages/trashcli/list.py", line 37, in run
    parse(argv)
  File "/nix/store/klc595vf3zg3prd68814dxscis3ii5f1-trash-cli-0.17.1.14/lib/python3.5/site-packages/trashcli/trash.py", line 110, in __call__
    self.default_action()
  File "/nix/store/klc595vf3zg3prd68814dxscis3ii5f1-trash-cli-0.17.1.14/lib/python3.5/site-packages/trashcli/list.py", line 51, in list_trash
    trashdirs.list_trashdirs()
  File "/nix/store/klc595vf3zg3prd68814dxscis3ii5f1-trash-cli-0.17.1.14/lib/python3.5/site-packages/trashcli/trash.py", line 151, in list_trashdirs
    self._for_each_volume_trashcan()
  File "/nix/store/klc595vf3zg3prd68814dxscis3ii5f1-trash-cli-0.17.1.14/lib/python3.5/site-packages/trashcli/trash.py", line 157, in _for_each_volume_trashcan
    for volume in self.mount_points():
  File "/nix/store/klc595vf3zg3prd68814dxscis3ii5f1-trash-cli-0.17.1.14/lib/python3.5/site-packages/trashcli/list_mount_points.py", line 5, in mount_points
    return list(mount_points_from_getmnt())
  File "/nix/store/klc595vf3zg3prd68814dxscis3ii5f1-trash-cli-0.17.1.14/lib/python3.5/site-packages/trashcli/list_mount_points.py", line 10, in mount_points_from_getmnt
    for elem in _mounted_filesystems_from_getmnt():
  File "/nix/store/klc595vf3zg3prd68814dxscis3ii5f1-trash-cli-0.17.1.14/lib/python3.5/site-packages/trashcli/list_mount_points.py", line 57, in _mounted_filesystems_from_getmnt
    libc = cdll.LoadLibrary(libc_name)
  File "/nix/store/wkl9lz79bdq503b3a22hpjblxj61r081-python3-3.5.3/lib/python3.5/ctypes/__init__.py", line 425, in LoadLibrary
    return self._dlltype(name)
  File "/nix/store/wkl9lz79bdq503b3a22hpjblxj61r081-python3-3.5.3/lib/python3.5/ctypes/__init__.py", line 347, in __init__
    self._handle = _dlopen(self._name, mode)
OSError: /lib/libc.so.6: cannot open shared object file: No such file or directory
```
