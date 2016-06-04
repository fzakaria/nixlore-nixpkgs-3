From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Guake broken
Date: Sat, 04 Jun 2016 18:55:51 +0000
Message-ID: <15978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15978
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Guake doesn't work:
```
$ guake

** (process:22080): WARNING **: Trying to register gtype 'GMountMountFlags' as enum when in fact it is of type 'GFlags'

** (process:22080): WARNING **: Trying to register gtype 'GDriveStartFlags' as enum when in fact it is of type 'GFlags'

** (process:22080): WARNING **: Trying to register gtype 'GSocketMsgFlags' as enum when in fact it is of type 'GFlags'
Traceback (most recent call last):
  File "/nix/store/34sscviv2lpz6vr308gg99rdc2hbhlis-python-2.7.11/lib/python2.7/runpy.py", line 162, in _run_module_as_main
    "__main__", fname, loader, pkg_name)
  File "/nix/store/34sscviv2lpz6vr308gg99rdc2hbhlis-python-2.7.11/lib/python2.7/runpy.py", line 72, in _run_code
    exec code in run_globals
  File "/nix/store/xph3irbygcsgja7ra0ar5bsyqm0n8k5z-guake-0.8.3/lib/python2.7/site-packages/guake/main.py", line 239, in <module>
    exec_main()
  File "/nix/store/xph3irbygcsgja7ra0ar5bsyqm0n8k5z-guake-0.8.3/lib/python2.7/site-packages/guake/main.py", line 230, in exec_main
    if not test_gconf():
  File "/nix/store/xph3irbygcsgja7ra0ar5bsyqm0n8k5z-guake-0.8.3/lib/python2.7/site-packages/guake/common.py", line 52, in test_gconf
    return c.dir_exists('/apps/guake')
glib.GError: Failed to contact configuration server; the most common cause is a missing or misconfigured D-Bus session bus daemon. See http://projects.gnome.org/gconf/ for information. (Details -  1: GetIOR failed: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.gnome.GConf was not provided by any .service files)
```
### Steps to reproduce

Install and run `guake`.
## Technical details
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
```
$ nixos-version
16.03.898.3111985 (Emu)
```
- Nix version: (run `nix-env --version`)
```
$ nix-env --version
nix-env (Nix) 1.11.2
```
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
```
$ nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"16.03.898.3111985"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15978
