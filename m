From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libdbus calls the wrong dbus-launch binary (was gnome-keyring-daemon[1898]: couldn't connect to dbus session bus)
Date: Tue, 10 Feb 2015 14:47:20 +0000
Message-ID: <4414.c73710533@nixpkgs.nixlore.dev>
In-Reply-To: <4414@nixpkgs.nixlore.dev>
References: <4414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4414#issuecomment-73710533
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is in libdbus, cc @vcunat @edolstra :

```
$ strings /nix/store/p264m3p92v87d5rkdd3jf3s6kpwcnjmd-dbus-libs-1.8.12/lib/libdbus-1.so.3.8.9|grep dbus-launch
/nix/store/p264m3p92v87d5rkdd3jf3s6kpwcnjmd-dbus-libs-1.8.12/bin/dbus-launch
```

Problem: dbus-tools depends on dbus-libs, but then dbus-libs should depend on dbus-tools because it calls dbus-launch :S
How do we solve this, much like the glibc /bin/sh problem :P
