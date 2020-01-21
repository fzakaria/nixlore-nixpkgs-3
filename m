From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Could not import the zenmapGUI.App module: 'No module named gtk'.
Date: Tue, 21 Jan 2020 20:54:00 +0000
Message-ID: <78211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78211
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
zenmap don't start

```
[davidak@X230:~]$ zenmap 
Could not import the zenmapGUI.App module: 'No module named gtk'.
I checked in these directories:
    /nix/store/860bq2fvahpgmk8bcqaxj1rg0zw0p7xs-nmap-graphical-7.80/bin
    /gtk-2.0
    /nix/store/q20xz6iq493vha5425cbr4l6q190b39i-python-2.7.17/lib/python2.7/site-packages
    /nix/store/859xdb4bdrli8zfvhcy37hrqzkcdjs91-python2.7-pygtk-2.24.0/lib/python2.7/site-packages
    /nix/store/44h5agf77br5bpzbdki2aj4cv5w4kms1-python2.7-pygobject-2.28.6/lib/python2.7/site-packages
    /nix/store/mm3b9nlb9r8ay8a19g8i8lhq6xa7jp4b-python2.7-pycairo-1.18.1/lib/python2.7/site-packages
    /nix/store/6jlas4s61wawznv6bsanq8f3a8bsmfyr-python2.7-pysqlite-2.8.3/lib/python2.7/site-packages
    /nix/store/860bq2fvahpgmk8bcqaxj1rg0zw0p7xs-nmap-graphical-7.80/lib/python2.7/site-packages
    /nix/store/q20xz6iq493vha5425cbr4l6q190b39i-python-2.7.17/lib/python27.zip
    /nix/store/q20xz6iq493vha5425cbr4l6q190b39i-python-2.7.17/lib/python2.7
    /nix/store/q20xz6iq493vha5425cbr4l6q190b39i-python-2.7.17/lib/python2.7/plat-linux2
    /nix/store/q20xz6iq493vha5425cbr4l6q190b39i-python-2.7.17/lib/python2.7/lib-tk
    /nix/store/q20xz6iq493vha5425cbr4l6q190b39i-python-2.7.17/lib/python2.7/lib-old
    /nix/store/q20xz6iq493vha5425cbr4l6q190b39i-python-2.7.17/lib/python2.7/lib-dynload
If you installed Zenmap in another directory, you may have to add the
modules directory to the PYTHONPATH environment variable.
```

**To Reproduce**
Steps to reproduce the behavior:
1. nix run nixpkgs.nmap_graphical
2. zenmap

same when installed with `nix-env -iA nixos.nmap_graphical`.

**Expected behavior**
zenmap starts :)

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.93, NixOS, 19.09.1815.caad1a78c47 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(davidak): `""`
 - channels(root): `"nixos-19.09.1815.caad1a78c47, nixos-hardware, nixos-unstable-20.03pre208413.e1eedf29e5d"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: nmap_graphical
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/78211
