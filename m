From: "erosennin" <erosennin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to start xpra with `xpra start`
Date: Thu, 26 Oct 2017 10:43:13 +0000
Message-ID: <30822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30822
X-GitHub-Login: erosennin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Attempting to start xpra manually with `xpra start` results in an Xorg error:
```
(EE) parse_vt_settings: Cannot open /dev/tty0 (Permission denied)
```

### Steps to reproduce

```
$ xpra start :100
Entering daemon mode; any further errors will be reported to:
  /run/user/1000/xpra/:100.log

$ cat /run/user/1000/xpra/:100.log

X.Org X Server 1.19.5
Release Date: 2017-10-12
X Protocol Version 11, Revision 0
Build Operating System: Linux 4.9.19 x86_64
Current Operating System: Linux ag 4.9.56 #1-NixOS SMP Thu Oct 12 19:24:22 UTC 2017 x86_64
Kernel command line: BOOT_IMAGE=(hd0,msdos1)//kernels/65cryq14k7skhw1fmrfa7cgnpmzmjzn4-linux-4.9.56-bzImage systemConfig=/nix/store/w30bshicd95fdbr33a5njmxn0bhf2vv9-nixos-system-ag-17.09.1756.c99239bca0 init=/nix/store/w30bshicd95fdbr33a5njmxn0bhf2vv9-nixos-system-ag-17.09.1756.c99239bca0/init loglevel=4 ip=:::::eth0:dhcp
Build Date: 21 October 2017  09:10:46PM

Current version of pixman: 0.34.0
        Before reporting problems, check http://wiki.x.org
        to make sure that you have the latest version.
Markers: (--) probed, (**) from config file, (==) default setting,
        (++) from command line, (!!) notice, (II) informational,
        (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
(++) Log file: "/run/user/1000/xpra/Xorg.:100.log", Time: Thu Oct 26 12:35:04 2017
(==) Using system config directory "/nix/store/16s6ca25rg574x843sh69yfanmy9ng9k-xorg-server-1.19.5/share/X11/xorg.conf.d"
(EE)
Fatal server error:
(EE) parse_vt_settings: Cannot open /dev/tty0 (Permission denied)
(EE)
(EE)
Please consult the The X.Org Foundation support
         at http://wiki.x.org
 for help.
(EE) Please also check the log file at "/run/user/1000/xpra/Xorg.:100.log" for additional information.
(EE)
(EE) Server terminated with error (1). Closing log file.
display :100 failed:
could not connect to X server on display ':100' after 3 seconds
2017-10-26 12:35:07,531 killing xvfb with pid 30696
2017-10-26 12:35:07,532 failed to kill xvfb process with pid 30696:
2017-10-26 12:35:07,532  [Errno 3] No such process
```

## Technical details

* System: 17.09.1813.bf3dbc2b38 (Hummingbird)
* Nix version: nix-env (Nix) 1.11.15
* Nixpkgs version: 17.09.1813.bf3dbc2b38
* Sandboxing enabled: build-use-sandbox = false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30822
