From: "telent" <telent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [nomerge] [WIP] make Xen compatible with EFI booting
Date: Mon, 11 Jan 2016 09:14:27 +0000
Message-ID: <12230.c170478267@nixpkgs.nixlore.dev>
In-Reply-To: <12230@nixpkgs.nixlore.dev>
References: <12230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12230#issuecomment-170478267
X-GitHub-Login: telent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This boots and runs under VirtualBox, modulo some kind of framebuffer corruption that makes the console unreadable.  I can't presently use it on real hardware, because my laptop (2012-era Samsung) is now having a major sulk about booting _anything_ in EFI mode and I've had to reinstall it using CSM.

That being so, I actually have no immediate use for any of this work.  If anyone wants to pick it up and try it/take it over/report back, all those options are acceptable to me ;-)

```
[dan@snot1:~/nixpkgs]$ ls -l /sys/firmware/efi/
total 0
-r--r--r--  1 root root 4096 Jan 11 09:10 config_table
drwxr-xr-x  2 root root    0 Jan  8 16:08 efivars
-r--r--r--  1 root root 4096 Jan 11 09:10 fw_platform_size
-r--------  1 root root 4096 Jan 11 09:10 systab
drwxr-xr-x 52 root root    0 Jan  8 16:08 vars

[dan@snot1:~/nixpkgs]$ ls -l /proc/xen/
total 0
-r--r--r-- 1 root root 0 Jan  8 16:08 capabilities
-rw------- 1 root root 0 Jan  8 16:08 privcmd
-rw------- 1 root root 0 Jan  8 16:08 xenbus
-rw------- 1 root root 0 Jan  8 16:08 xsd_kva
-rw------- 1 root root 0 Jan  8 16:08 xsd_port
```
