From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: IBus input methods having no effect in GTK2
Date: Sun, 07 Aug 2016 18:37:55 +0000
Message-ID: <11558.c238099877@nixpkgs.nixlore.dev>
In-Reply-To: <11558@nixpkgs.nixlore.dev>
References: <11558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11558#issuecomment-238099877
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that makes sense, thanks.  When I switch to staging, IBus starts, but when I try to activate Anthy via the tray applet, it fails with the warning below, and EN stays active.  I couldn't see where this was actually being written to; there were no relevant IBus or Anthy messages in `journalctl`, `journalctl --user`, `.xsession-errors`.  I'm starting IBus with `ibus-daemon -d -x`.  My NixOS configuration is [here](http://khumba.net/tmp2/nixos.tar.bz2).

```
$ strace -p $(pidof ibus-ui-gtk3) -s 1000
...lots of garbage...
futex(0x2655030, FUTEX_WAKE_PRIVATE, 1) = 1
futex(0x265d1a0, FUTEX_WAKE_PRIVATE, 1) = 1
futex(0x261b278, FUTEX_WAKE_PRIVATE, 1) = 1
poll([{fd=12, events=POLLIN}], 1, 16000) = 1 ([{fd=12, revents=POLLIN}])
poll([{fd=12, events=POLLIN}], 1, 16000) = 1 ([{fd=12, revents=POLLIN}])
read(12, "\1\0\0\0\0\0\0\0", 16)        = 8
poll([{fd=12, events=POLLIN}], 1, 16000

* LONG PAUSE HERE *

) = 1 ([{fd=12, revents=POLLIN}])
read(12, "\1\0\0\0\0\0\0\0", 16)        = 8
write(12, "\1\0\0\0\0\0\0\0", 8)        = 8
futex(0x27ef420, FUTEX_WAKE_PRIVATE, 2147483647) = 0
close(12)                               = 0
write(2, "\n(ibus-ui-gtk3:1676): IBUS-WARNING **: ibus_bus_call_sync: org.freedesktop.IBus.SetGlobalEngine: GDBus.Error:org.freedesktop.DBus.Error.Failed: Set global engine failed: Timeout was reached\n", 190) = 190
write(2, "\n(ibus-ui-gtk3:1676): IBUS-WARNING **: panel.vala:812: Switch engine to anthy failed.\n", 86) = 86
recvmsg(3, 0x7ffd19ee3200, 0)           = -1 EAGAIN (Resource temporarily unavailable)
```
