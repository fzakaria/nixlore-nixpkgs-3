From: "kototama" <kototama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Xpra failing to start on 16.03
Date: Fri, 08 Apr 2016 19:31:50 +0000
Message-ID: <14540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14540
X-GitHub-Login: kototama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Xpra fails to start on NixOS 16.03.526.567b65d. I also tried to install the `rencode` Python module as a fix ; without success.

```
[root@nixos:~]# xpra start :222
2016-04-08 21:27:49,615 rencode import error: No module named rencode

Warning: running as root

[root@nixos:~]# Entering daemon mode; any further errors will be reported to:
  /root/.xpra/:222.log


[root@nixos:~]# nix-env -iA nixos.python27Packages.rencode
replacing old ‘python2.7-rencode-git20150810’
installing ‘python2.7-rencode-git20150810’

[root@nixos:~]# xpra start :222
2016-04-08 21:28:00,934 rencode import error: No module named rencode

Warning: running as root

[root@nixos:~]# Entering daemon mode; any further errors will be reported to:
  /root/.xpra/:222.log
^C

[root@nixos:~]# cat /root/.xpra/:222.log

X.Org X Server 1.17.4
Release Date: 2015-10-28
X Protocol Version 11, Revision 0
Build Operating System: Linux 3.14.54 i686 
Current Operating System: Linux nixos 4.4.6 #1-NixOS SMP Wed Mar 16 15:43:17 UTC 2016 i686
Kernel command line: BOOT_IMAGE=(hd0,msdos1)/nix/store/kszxdc6wxbzbc3mhvpzrjlina9ynriwq-linux-4.4.6/bzImage systemConfig=/nix/store/x99zi6ncq50qc3hjhgg8ydmjysxahjvs-nixos-system-nixos-16.03.498.f8a5d1e init=/nix/store/x99zi6ncq50qc3hjhgg8ydmjysxahjvs-nixos-system-nixos-16.03.498.f8a5d1e/init loglevel=4
Build Date: 30 March 2016  09:59:32AM

Current version of pixman: 0.34.0
    Before reporting problems, check http://wiki.x.org
    to make sure that you have the latest version.
Markers: (--) probed, (**) from config file, (==) default setting,
    (++) from command line, (!!) notice, (II) informational,
    (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
(++) Log file: "/root/.xpra/Xorg.:222.log", Time: Fri Apr  8 21:28:00 2016
(==) Using system config directory "/nix/store/s4r2s1rgqxqgcwrh1b6c0pq73skjdcr4-xorg-server-1.17.4/share/X11/xorg.conf.d"
(EE) 
Fatal server error:
(EE) no screens found(EE) 
(EE) 
Please consult the The X.Org Foundation support 
     at http://wiki.x.org
 for help. 
(EE) Please also check the log file at "/root/.xpra/Xorg.:222.log" for additional information.
(EE) 
(EE) Server terminated with error (1). Closing log file.

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14540
