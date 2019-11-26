From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] balsa: 2.5.7 -> 2.5.9
Date: Tue, 26 Nov 2019 14:42:36 +0000
Message-ID: <74118.c558660444@nixpkgs.nixlore.dev>
In-Reply-To: <74118@nixpkgs.nixlore.dev>
References: <74118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74118#issuecomment-558660444
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am getting the same:
```
$ env G_MESSAGES_DEBUG=all result/bin/balsa-ab
(balsa-ab:7201): GLib-GIO-DEBUG: 15:34:16.601: _g_io_module_get_default: Found default implementation gvfs (GDaemonVfs) for ‘gio-vfs’
(balsa-ab:7201): Gtk-DEBUG: 15:34:16.636: Connecting to session manager
fish: “env G_MESSAGES_DEBUG=all result…” terminated by signal SIGSEGV (Address boundary error)
```
Backtrace:
```
#0  0x000000000040ca13 in main (argc=<optimized out>, argv=<optimized out>) at ab-main.c:1101
```
https://gitlab.gnome.org/GNOME/balsa/blob/2.5.9/src/ab-main.c#L1101

Valgrind:
```
==8010== 
==8010== 1 errors in context 1 of 30:
==8010== Invalid read of size 8
==8010==    at 0x40CA13: main (ab-main.c:1124)
==8010==  Address 0x0 is not stack'd, malloc'd or (recently) free'd
```
https://gitlab.gnome.org/GNOME/balsa/blob/2.5.9/src/ab-main.c#L1124

-----

But I get that crash with Balsa 2.5.7 too, so it probably is not regression.
