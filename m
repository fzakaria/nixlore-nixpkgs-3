From: "rand00" <rand00@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Zim pkg fails to start -
Date: Sun, 02 Nov 2014 20:04:15 +0000
Message-ID: <4786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4786
X-GitHub-Login: rand00
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Zim fails to start (but it builds) - I'm using the 'nixos-unstable' channel
```
** (process:1938): WARNING **: Trying to register gtype 'GMountMountFlags' as enum when in fact it is of type 'GFlags'

** (process:1938): WARNING **: Trying to register gtype 'GDriveStartFlags' as enum when in fact it is of type 'GFlags'

** (process:1938): WARNING **: Trying to register gtype 'GSocketMsgFlags' as enum when in fact it is of type 'GFlags'
WARNING: Can not import 'xdg.Mime' - falling back to 'mimetypes'
Traceback (most recent call last):
  File "/nix/store/bv6x3wwywwrnaal8nnfi89dnjw8igzln-zim-0.60/bin/.zim-wrapped", line 38, in <module>
    import zim
  File "/nix/store/bv6x3wwywwrnaal8nnfi89dnjw8igzln-zim-0.60/lib/python2.7/site-packages/zim/__init__.py", line 192, in <module>
    % map(str, zim.config.data_dirs())
AssertionError: ERROR: Could not find data files in path: 
['/root/.local/share/zim', '/root/.nix-profile/share/zim', '/nix/var/nix/profiles/default/share/zim', '/run/current-system/sw/share/zim']
Try setting XDG_DATA_DIRS

```
pkg-link https://github.com/NixOS/nixpkgs/tree/701cd705024d81b137f2ce0f3abf4730ec760b9a/pkgs/applications/office/zim

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4786
