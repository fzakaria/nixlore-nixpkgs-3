From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: fix build
Date: Tue, 28 Feb 2017 07:32:05 +0000
Message-ID: <23258.c282964225@nixpkgs.nixlore.dev>
In-Reply-To: <23258@nixpkgs.nixlore.dev>
References: <23258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23258#issuecomment-282964225
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It builds fine, but when trying to run VirtualBox:

```
$ VirtualBox 

** (VirtualBox:7000): WARNING **: Error retrieving accessibility bus address: org.freedesktop.systemd1.NoSuchUnit: Unit at-spi-dbus-bus.service not found.
Qt FATAL: Cannot mix incompatible Qt library (version 0x50601) with this library (version 0x50701)
Aborted
```

I think this must be an impurity on my system, because qt5.6 is not in the virtualbox closure.

I have ensured my "nix-env" packages are built from the same commit as the rest of the system and moved trolltech config files out of the way ```~/.config/Trolltech* ~/.config/Trolltech.bak```.

Strace doesn't work:

```
$ strace -olog -f -s300 VirtualBox 
VirtualBox: /nix/store/3xsjm8rfpy0ysfjs1pcybj33fsigszgp-wrapper.c:203: main: Assertion `!(st.st_mode & S_ISUID) || (st.st_uid == geteuid())' failed.
Aborted
```

What other places can VirtualBox keep a reference to qt5.6?
