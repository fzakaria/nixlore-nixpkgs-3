From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba: fix autostart service
Date: Sat, 12 Oct 2019 21:23:05 +0000
Message-ID: <41841.c541362572@nixpkgs.nixlore.dev>
In-Reply-To: <41841@nixpkgs.nixlore.dev>
References: <41841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41841#issuecomment-541362572
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm checked samba with this update. This variant used to work, now - not working.

```
окт 13 00:16:26 elven.pw smbd[4299]: ^[[0;1;39m[2019/10/13 00:16:26.447867,  0] ../../source3/lib/interface.c:652(load_interfaces)
окт 13 00:16:26 elven.pw smbd[4299]: ^[[0;1;39m  WARNING: no network interfaces found
окт 13 00:16:26 elven.pw smbd[4299]: ^[[0;1;39m[2019/10/13 00:16:26.943689,  0] ../../lib/util/become_daemon.c:136(daemon_ready)
окт 13 00:16:26 elven.pw smbd[4299]: ^[[0;1;39m  daemon_ready: daemon 'smbd' finished starting up and ready to serve connections
окт 13 00:16:26 elven.pw smbd[4299]: ^[[0;1;39m[2019/10/13 00:16:26.943798,  0] ../../source3/smbd/server.c:1298(open_sockets_smbd)
окт 13 00:16:26 elven.pw smbd[4299]: ^[[0;1;39m  open_sockets_smbd: No sockets available to bind to.
окт 13 00:16:26 elven.pw smbd[4299]: ^[[0;1;39m[2019/10/13 00:16:26.944074,  0] ../../source3/lib/util.c:824(smb_panic_s3)
окт 13 00:16:26 elven.pw smbd[4299]: ^[[0;1;39m  PANIC (pid 4299): open_sockets_smbd() failed
окт 13 00:16:26 elven.pw smbd[4299]: ^[[0;1;39m[2019/10/13 00:16:26.962405,  0] ../../lib/util/fault.c:261(log_stack_trace)
окт 13 00:16:26 elven.pw smbd[4299]: ^[[0;1;39m  BACKTRACE: 9 stack frames:
окт 13 00:16:26 elven.pw smbd[4299]: ^[[0;1;39m   #0 /nix/store/6c2fqjzcl238a1990ldcvi0zjcga7368-samba-4.10.8/lib/libsamba-util.so.0(log_stack_trace+0x32) [0x7278b091b002]
окт 13 00:16:26 elven.pw smbd[4299]: ^[[0;1;39m   #1 /nix/store/6c2fqjzcl238a1990ldcvi0zjcga7368-samba-4.10.8/lib/libsmbconf.so.0(smb_panic_s3+0x18) [0x7278b02361f8]
окт 13 00:16:26 elven.pw smbd[4299]: ^[[0;1;39m   #2 /nix/store/6c2fqjzcl238a1990ldcvi0zjcga7368-samba-4.10.8/lib/libsamba-util.so.0(smb_panic+0x2d) [0x7278b091b10d]
окт 13 00:16:26 elven.pw smbd[4299]: ^[[0;1;39m   #3 /nix/store/6c2fqjzcl238a1990ldcvi0zjcga7368-samba-4.10.8/lib/samba/libsmbd-base-samba4.so(+0x165f0e) [0x7278b06ebf0e]
окт 13 00:16:26 elven.pw smbd[4299]: ^[[0;1;39m   #4 /nix/store/6c2fqjzcl238a1990ldcvi0zjcga7368-samba-4.10.8/lib/samba/libsmbd-base-samba4.so(+0x166273) [0x7278b06ec273]
окт 13 00:16:26 elven.pw smbd[4299]: ^[[0;1;39m   #5 /nix/store/6c2fqjzcl238a1990ldcvi0zjcga7368-samba-4.10.8/lib/samba/libsmbd-shim-samba4.so(exit_server+0x14) [0x7278af92a294]
окт 13 00:16:26 elven.pw smbd[4299]: ^[[0;1;39m   #6 /nix/store/6c2fqjzcl238a1990ldcvi0zjcga7368-samba-4.10.8/sbin/smbd(main+0x1365) [0x5bfc76b42375]
окт 13 00:16:26 elven.pw smbd[4299]: ^[[0;1;39m   #7 /nix/store/6yaj6n8l925xxfbcd65gzqx3dz7idrnn-glibc-2.27/lib/libc.so.6(__libc_start_main+0xee) [0x7278af0bbb8e]
окт 13 00:16:26 elven.pw smbd[4299]: ^[[0;1;39m   #8 /nix/store/6c2fqjzcl238a1990ldcvi0zjcga7368-samba-4.10.8/sbin/smbd(_start+0x2a) [0x5bfc76b42e0a]
окт 13 00:16:26 elven.pw smbd[4299]: ^[[0;1;39m[2019/10/13 00:16:26.962547,  0] ../../source3/lib/dumpcore.c:318(dump_core)
окт 13 00:16:26 elven.pw smbd[4299]: ^[[0;1;39m  coredump is handled by helper binary specified at /proc/sys/kernel/core_pattern
```

Need revert PR?
