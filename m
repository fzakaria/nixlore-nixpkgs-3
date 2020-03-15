From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: upower segfaults on 20.03 unless service is enabled
Date: Sun, 15 Mar 2020 04:08:13 +0000
Message-ID: <82529.c599165323@nixpkgs.nixlore.dev>
In-Reply-To: <82529@nixpkgs.nixlore.dev>
References: <82529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82529#issuecomment-599165323
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ gdb -ex run --args $(nix-build -E 'with (import <nixpkgs> {}); upower.overrideAttrs (_: { dontStrip = true; CFLAGS = "-O0 -g"; })' -Q)/bin/upower -e

Reading symbols from /nix/store/1zv1y934xq3y3q37z4ammgykn54ykcar-upower-0.99.11/bin/upower...
Starting program: /nix/store/1zv1y934xq3y3q37z4ammgykn54ykcar-upower-0.99.11/bin/upower -e
[Thread debugging using libthread_db enabled]
Using host libthread_db library "/nix/store/sc7lh1dhvd7fg28d7dxwsqzfcinnr6j5-glibc-2.30/lib/libthread_db.so.1".

(upower:26961): libupower-glib-WARNING **: 22:41:26.048: up_client_get_devices failed: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.UPower was not provided by any .service files

Thread 1 "upower" received signal SIGSEGV, Segmentation fault.
0x0000000000402ef0 in main (argc=1, argv=0x7fffffffd278) at up-tool.c:318
318     up-tool.c: No such file or directory.
```
https://github.com/freedesktop/upower/blob/master/tools/up-tool.c#L316-L318

It looks like `up_client_get_devices (client)` fails and returns a null pointer to set as `devices`, which then causes the segfault on `for (i=0; i < devices->len; i++) {`
