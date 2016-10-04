From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Verify that X server logs are written to the journal
Date: Tue, 04 Oct 2016 21:57:20 +0000
Message-ID: <19236.c251525832@nixpkgs.nixlore.dev>
In-Reply-To: <19236@nixpkgs.nixlore.dev>
References: <19236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19236#issuecomment-251525832
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `slim` is working:

```
~ > journalctl -b -u display-manager.service | head -n 30
-- Logs begin at Tue 2016-07-12 23:25:34 UTC, end at Tue 2016-10-04 21:56:32 UTC. --
Sep 30 22:56:30 nova-nixos systemd[1]: Starting X11 Server...
Sep 30 22:56:30 nova-nixos systemd[1]: Started X11 Server.
Sep 30 22:56:30 nova-nixos display-manager[908]: /nix/store/xml3y9cirx8c8yrz2k61nx9k575djrs-- Logs begin at Tue 2016-07-12 23:25:34 UTC, end at Tue 2016-10-04 21:56:32 UTC. --
Sep 30 22:56:30 nova-nixos systemd[1]: Starting X11 Server...
Sep 30 22:56:30 nova-nixos systemd[1]: Started X11 Server.
Sep 30 22:56:30 nova-nixos display-manager[908]: /nix/store/xml3y9cirx8c8yrz2k61nx9k575djrsb-xsession 'xterm + i3-gaps' - xterm + i3-gaps
Sep 30 22:56:30 nova-nixos display-manager[908]: /nix/store/xml3y9cirx8c8yrz2k61nx9k575djrsb-xsession 'xterm' - xterm
Sep 30 22:56:30 nova-nixos display-manager[908]: /nix/store/xml3y9cirx8c8yrz2k61nx9k575djrsb-xsession 'none + i3-gaps' - none + i3-gaps
Sep 30 22:56:31 nova-nixos display-manager[908]: /nix/store/xml3y9cirx8c8yrz2k61nx9k575djrsb-xsession 'xterm + i3-gaps' - xterm + i3-gaps
Sep 30 22:56:31 nova-nixos display-manager[908]: /nix/store/xml3y9cirx8c8yrz2k61nx9k575djrsb-xsession 'xterm' - xterm
Sep 30 22:56:31 nova-nixos display-manager[908]: /nix/store/xml3y9cirx8c8yrz2k61nx9k575djrsb-xsession 'none + i3-gaps' - none + i3-gaps
Sep 30 22:56:31 nova-nixos display-manager[908]: /nix/store/z3immh2y0i8cy5di8l3d2lylqkb9q7rd-xauth-1.0.9/bin/xauth:  file /var/run/slim.auth does not exist
Sep 30 22:56:31 nova-nixos display-manager[908]: X.Org X Server 1.18.3
Sep 30 22:56:31 nova-nixos display-manager[908]: Release Date: 2016-04-04
Sep 30 22:56:31 nova-nixos display-manager[908]: X Protocol Version 11, Revision 0
Sep 30 22:56:31 nova-nixos display-manager[908]: Build Operating System: Linux 3.14.58 x86_64
Sep 30 22:56:31 nova-nixos display-manager[908]: Current Operating System: Linux nova-nixos 4.4.22 #1-NixOS SMP Sat Sep 24 08:08:14 UTC 2016 x86_64
Sep 30 22:56:31 nova-nixos display-manager[908]: Kernel command line: initrd=\efi\nixos\xan4bpwf1gbfiid0f5rbkagy1c4arh4w-initrd-initrd.efi systemConfig=/nix/store/8qp37bi0sxrnfyrlwdchwh6b602im34k-nixos-system-nova-nixos-17.03.git.0b3af01 init=/nix/store/8qp37bi0sxrnfyrlwdchwh6b602im34k-nixos-system-nova-nixos-17.03.git.0b3af01/init loglevel=4
Sep 30 22:56:31 nova-nixos display-manager[908]: Build Date: 27 September 2016  08:36:08AM
Sep 30 22:56:31 nova-nixos display-manager[908]:  
Sep 30 22:56:31 nova-nixos display-manager[908]: Current version of pixman: 0.34.0
Sep 30 22:56:31 nova-nixos display-manager[908]:         Before reporting problems, check http://wiki.x.org
Sep 30 22:56:31 nova-nixos display-manager[908]:         to make sure that you have the latest version.
Sep 30 22:56:31 nova-nixos display-manager[908]: Markers: (--) probed, (**) from config file, (==) default setting,
Sep 30 22:56:31 nova-nixos display-manager[908]:         (++) from command line, (!!) notice, (II) informational,
Sep 30 22:56:31 nova-nixos display-manager[908]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Sep 30 22:56:31 nova-nixos display-manager[908]: (++) Log file: "/dev/null", Time: Fri Sep 30 22:56:31 2016
Sep 30 22:56:31 nova-nixos display-manager[908]: (++) Using config file: "/nix/store/nndh851fsphr2n60180c5if5p7pa8zcf-xserver.conf"
Sep 30 22:56:31 nova-nixos display-manager[908]: (==) Using config directory: "/etc/X11/xorg.conf.d"
Sep 30 22:56:31 nova-nixos display-manager[908]: (==) Using system config directory "/nix/store/hjv16vrk58vnv1q527rx7fnjd9y076i1-xorg-server-1.18.3/share/X11/xorg.conf.d"
Sep 30 22:56:31 nova-nixos display-manager[908]: (==) ServerLayout "Layout[all]"
Sep 30 22:56:31 nova-nixos display-manager[908]: (**) |-->Screen "Screen-ati[0]" (0)
```
