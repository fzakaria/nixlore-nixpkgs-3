From: "spacehitchhiker42" <spacehitchhiker42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: playonlinux can't find libgobject
Date: Sat, 23 Apr 2016 02:22:21 +0000
Message-ID: <14914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14914
X-GitHub-Login: spacehitchhiker42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

added playonlinux  to systempackages. running playonlinux form the terminal gives this output
```
Looking for python... 2.7.11 - wxversion(s): 2.8-gtk2-unicode
Traceback (most recent call last):
  File "/nix/store/1n29m7iq3szxhxwydvrvqmjbhg2apvji-playonlinux-4.2.9/share/playonlinux/python/check_python.py", line 7, in <module>
    import wx
  File "/nix/store/830m9na34q830g085bz7970n8fpisvvb-wxPython-2.8.12.1/lib/python2.7/site-packages/wx-2.8-gtk2-unicode/wx/__init__.py", line 45, in <module>
    from wx._core import *
  File "/nix/store/830m9na34q830g085bz7970n8fpisvvb-wxPython-2.8.12.1/lib/python2.7/site-packages/wx-2.8-gtk2-unicode/wx/_core.py", line 4, in <module>
    import _core_
ImportError: libgobject-2.0.so.0: cannot open shared object file: No such file or directory
failed tests
Looking for python2.7... 2.7.11 - wxversion(s): 2.8-gtk2-unicode
Traceback (most recent call last):
  File "/nix/store/1n29m7iq3szxhxwydvrvqmjbhg2apvji-playonlinux-4.2.9/share/playonlinux/python/check_python.py", line 7, in <module>
    import wx
  File "/nix/store/830m9na34q830g085bz7970n8fpisvvb-wxPython-2.8.12.1/lib/python2.7/site-packages/wx-2.8-gtk2-unicode/wx/__init__.py", line 45, in <module>
    from wx._core import *
  File "/nix/store/830m9na34q830g085bz7970n8fpisvvb-wxPython-2.8.12.1/lib/python2.7/site-packages/wx-2.8-gtk2-unicode/wx/_core.py", line 4, in <module>
    import _core_
ImportError: libgobject-2.0.so.0: cannot open shared object file: No such file or directory
failed tests
Looking for python2.6... which: no python2.6 in (/nix/store/fyhkq4h356cfpnaxgglphxhgrlawva7s-cabextract-1.6/bin:/nix/store/ccmyi36pqr600f2bq7nivbahnczkfqf3-python-2.7.11/bin:/nix/store/s6z1y55yaic8vyfkpa92q7ybyzrkwkdl-gettext-0.19.7/bin:/nix/store/vzz1j63w5vs4iqydbyq606jxwdgq3cpc-glxinfo-8.1.0/bin:/nix/store/1pv8z79v2cii2yqgg2jhr7m1bs7bb89j-gnupg1compat-0/bin:/nix/store/wr3vp60m2iajm1dqmfwdq6nkkajay857-icoutils-0.31.0/bin:/nix/store/9jsmiibvlxkrl7mwvp993dj2w6zsc9cw-imagemagick-6.9.2-0/bin:/nix/store/dm6x6i27p88cqdmr705gbr1cisy7j9l6-netcat-gnu-0.7.1/bin:/nix/store/8sh5vy2cav8ngdv7rdis2nl2j251l3jp-p7zip-9.38/bin:/nix/store/73n658r4lkdxn1460zgfyypxad7bnj12-unzip-6.0/bin:/nix/store/mfji387mbxrs9x6hwixfknr6qhnm768k-wget-1.17.1/bin:/nix/store/fa3h51605pqsw6yaij6k4c9g6vc7nw4d-wine-1.8.1/bin:/nix/store/9i4d67ngqsw50c68j8jymy9clz8r4r0h-xdg-user-dirs-0.15/bin:/nix/store/gmki25inmk8dn0lrf34x2pcc7inymc60-xterm-320/bin:/nix/store/pxmb3i6anrh86rwsr1f58h52imd4p2rg-which-2.21/bin:/nix/store/yd4bk6biwjiinzi96kwx4wiaxjnrz8sl-curl-7.47.1/bin:/root/bin:/var/setuid-wrappers:/root/.nix-profile/bin:/root/.nix-profile/sbin:/root/.nix-profile/lib/kde4/libexec:/nix/var/nix/profiles/default/bin:/nix/var/nix/profiles/default/sbin:/nix/var/nix/profiles/default/lib/kde4/libexec:/run/current-system/sw/bin:/run/current-system/sw/sbin:/run/current-system/sw/lib/kde4/libexec)

Looking for python2... 2.7.11 - wxversion(s): 2.8-gtk2-unicode
Traceback (most recent call last):
  File "/nix/store/1n29m7iq3szxhxwydvrvqmjbhg2apvji-playonlinux-4.2.9/share/playonlinux/python/check_python.py", line 7, in <module>
    import wx
  File "/nix/store/830m9na34q830g085bz7970n8fpisvvb-wxPython-2.8.12.1/lib/python2.7/site-packages/wx-2.8-gtk2-unicode/wx/__init__.py", line 45, in <module>
    from wx._core import *
  File "/nix/store/830m9na34q830g085bz7970n8fpisvvb-wxPython-2.8.12.1/lib/python2.7/site-packages/wx-2.8-gtk2-unicode/wx/_core.py", line 4, in <module>
    import _core_
ImportError: libgobject-2.0.so.0: cannot open shared object file: No such file or directory
failed tests
Please install python before trying to run this program
```
### Steps to reproduce

install playonlinux and try to run from terminal
## Technical details
- System: 16.03.503.3f96280 (Emu)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.03.503.3f96280

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14914
