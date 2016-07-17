From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pythonPackages.pyqt5 is broken on master
Date: Sun, 17 Jul 2016 18:02:52 +0000
Message-ID: <17045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17045
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`pyqt5` is broken on master. 

While I didn't let it finish, it did seem to build on 5e5165ec6f9171ea831b4f05c141ad74d888a5f0 that is, before some changes by @ttuegel.
### Steps to reproduce

```
$ nix-shell -p python35Packages.pyqt5 -I nixpkgs=.
these derivations will be built:
  /nix/store/dqbdd8fl5dhc6jshfzvz3hq4xfm39ixr-python3.5-PyQt-5.5.1.drv
building path(s) ‘/nix/store/y6qf6k25d53lgh3dncin48l9g92mvy32-python3.5-PyQt-5.5.1’
unpacking sources
unpacking source archive /nix/store/c962n5b434y99k11rmmp4vg96nwp5kkl-PyQt-gpl-5.5.1.tar.gz
source root is PyQt-gpl-5.5.1
setting SOURCE_DATE_EPOCH to timestamp 1445773362 of file PyQt-gpl-5.5.1/doc/html/signals_slots.html
patching sources
configuring
/nix/store/c9b2l1hykl4mabgw53rk2z76d5q05vrm-dbus-python-1.2.4/share:
/nix/store/c9b2l1hykl4mabgw53rk2z76d5q05vrm-dbus-python-1.2.4/share/doc:
/nix/store/c9b2l1hykl4mabgw53rk2z76d5q05vrm-dbus-python-1.2.4/share/doc/dbus-python:
/nix/store/c9b2l1hykl4mabgw53rk2z76d5q05vrm-dbus-python-1.2.4/include:
/nix/store/c9b2l1hykl4mabgw53rk2z76d5q05vrm-dbus-python-1.2.4/include/dbus-1.0:
/nix/store/c9b2l1hykl4mabgw53rk2z76d5q05vrm-dbus-python-1.2.4/include/dbus-1.0/dbus:
/nix/store/c9b2l1hykl4mabgw53rk2z76d5q05vrm-dbus-python-1.2.4/lib:
/nix/store/c9b2l1hykl4mabgw53rk2z76d5q05vrm-dbus-python-1.2.4/lib/pkgconfig:
/nix/store/c9b2l1hykl4mabgw53rk2z76d5q05vrm-dbus-python-1.2.4/lib/python3.5:
/nix/store/c9b2l1hykl4mabgw53rk2z76d5q05vrm-dbus-python-1.2.4/lib/python3.5/site-packages:
/nix/store/c9b2l1hykl4mabgw53rk2z76d5q05vrm-dbus-python-1.2.4/lib/python3.5/site-packages/dbus:
/nix/store/c9b2l1hykl4mabgw53rk2z76d5q05vrm-dbus-python-1.2.4/lib/python3.5/site-packages/dbus/__pycache__:
/nix/store/c9b2l1hykl4mabgw53rk2z76d5q05vrm-dbus-python-1.2.4/lib/python3.5/site-packages/dbus/mainloop:
/nix/store/c9b2l1hykl4mabgw53rk2z76d5q05vrm-dbus-python-1.2.4/lib/python3.5/site-packages/dbus/mainloop/__pycache__:
Error: Failed to determine the detail of your Qt installation. Try again using
the --verbose flag to see more detail about the problem.
Querying qmake about your Qt installation...
Determining the details of your Qt installation...
/nix/store/517s8rgjl7yda8s3kfzlxnp0zapsix13-qtbase-5.5.1-dev/bin/qmake -o qtdetail.mk qtdetail.pro
Could not find qmake configuration file linux-g++.
Error processing project file: qtdetail.pro
builder for ‘/nix/store/dqbdd8fl5dhc6jshfzvz3hq4xfm39ixr-python3.5-PyQt-5.5.1.drv’ failed with exit code 1
error: build of ‘/nix/store/dqbdd8fl5dhc6jshfzvz3hq4xfm39ixr-python3.5-PyQt-5.5.1.drv’ failed
/run/current-system/sw/bin/nix-shell: failed to build all dependencies
```
## Technical details
- Nixpkgs version: 23c1d17e9d555a2855fc000e3458e05c0991832f

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17045
