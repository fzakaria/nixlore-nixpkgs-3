From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Login fails with lightdm
Date: Wed, 27 May 2015 10:24:58 +0000
Message-ID: <7902.c105854942@nixpkgs.nixlore.dev>
In-Reply-To: <7902@nixpkgs.nixlore.dev>
References: <7902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7902#issuecomment-105854942
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So apparently nobody noticed that in the logs above, lightdm is actually crashing:
```
May 23 02:42:37 lenalee systemd[1]: display-manager.service: main process exited, code=killed, status=6/ABRT
May 23 02:42:37 lenalee systemd[1]: Unit display-manager.service entered failed state.
```
Let's GDB:
```
#0  0xb772dd00 in __kernel_vsyscall ()
#1  0xb71c7537 in raise () from /nix/store/h01rfpdscyggr2vx567qlknf9vzv7zfj-glibc-2.21/lib/libc.so.6
#2  0xb71c8c06 in abort () from /nix/store/h01rfpdscyggr2vx567qlknf9vzv7zfj-glibc-2.21/lib/libc.so.6
#3  0xb7147896 in __nptl_setxid_error () from /nix/store/h01rfpdscyggr2vx567qlknf9vzv7zfj-glibc-2.21/lib/libpthread.so.0
#4  0xb7147add in __nptl_setxid () from /nix/store/h01rfpdscyggr2vx567qlknf9vzv7zfj-glibc-2.21/lib/libpthread.so.0
#5  0xb724ff84 in setresgid () from /nix/store/h01rfpdscyggr2vx567qlknf9vzv7zfj-glibc-2.21/lib/libc.so.6
#6  0x0806d767 in privileges_drop ()
#7  0x0807193e in dmrc_load ()
#8  0x0806f274 in load_dmrc ()
#9  0x08070c37 in common_user_get_language ()
#10 0x08070cd0 in common_user_set_language ()
#11 0x080527d1 in read_cb ()
#12 0x080525d0 in read_cb ()
#13 0xb74a2f05 in g_io_unix_dispatch () from /nix/store/am6cgml4drp6sb687lmyb1i3laihg3pp-glib-2.44.0/lib/libglib-2.0.so.0
#14 0xb745d767 in g_main_context_dispatch () from /nix/store/am6cgml4drp6sb687lmyb1i3laihg3pp-glib-2.44.0/lib/libglib-2.0.so.0
#15 0xb745db28 in g_main_context_iterate.isra () from /nix/store/am6cgml4drp6sb687lmyb1i3laihg3pp-glib-2.44.0/lib/libglib-2.0.so.0
#16 0xb745de23 in g_main_loop_run () from /nix/store/am6cgml4drp6sb687lmyb1i3laihg3pp-glib-2.44.0/lib/libglib-2.0.so.0
#17 0x0804e8af in main ()
```
So, `setresgid` is failing and glibc is `abort()`-ing. Let's strace:
```
[pid   776] capget({_LINUX_CAPABILITY_VERSION_3, 0}, NULL) = 0
[pid   776] capset({_LINUX_CAPABILITY_VERSION_3, 0}, {CAP_IPC_LOCK, CAP_IPC_LOCK, 0}) = 0
[pid   776] mlock(0xb59a3000, 32768)    = 0
[pid   776] capget({_LINUX_CAPABILITY_VERSION_3, 0}, NULL) = 0
[pid   776] capset({_LINUX_CAPABILITY_VERSION_3, 0}, {0, CAP_IPC_LOCK, 0}) = 0
...
[pid   776] setresgid32(100, 100, -1 <unfinished ...>
[pid   776] <... setresgid32 resumed> ) = -1 EPERM (Operation not permitted)
...
[pid   776] tgkill(776, 776, SIGABRT)   = 0
[pid   776] --- SIGABRT {si_signo=SIGABRT, si_code=SI_TKILL, si_pid=776, si_uid=0} ---
[pid   783] +++ killed by SIGABRT +++
[pid   780] +++ killed by SIGABRT +++
+++ killed by SIGABRT +++
```
So `setresgid32` fails due to `EPERM`, just before we did some `capset` calls. Suspicious. Let's see who's doing that:
```
Breakpoint 1, 0xb7321890 in capset () from /nix/store/h01rfpdscyggr2vx567qlknf9vzv7zfj-glibc-2.21/lib/libc.so.6
(gdb) bt
#0  0xb7321890 in capset () from /nix/store/h01rfpdscyggr2vx567qlknf9vzv7zfj-glibc-2.21/lib/libc.so.6
#1  0xb71c23ef in cap_set_proc () from /nix/store/2hq6qqxxlxq8ffm83040nb4lq894sdjk-libcap-2.24/lib/libcap.so.2
#2  0xb73f6f99 in secmem_init () from /nix/store/j7d45zhp3xvqzv34747ywr0m7lj4ijsi-libgcrypt-1.6.3/lib/libgcrypt.so.20
#3  0xb73f720a in _gcry_secmem_malloc_internal () from /nix/store/j7d45zhp3xvqzv34747ywr0m7lj4ijsi-libgcrypt-1.6.3/lib/libgcrypt.so.20
#4  0xb73f7438 in _gcry_secmem_malloc () from /nix/store/j7d45zhp3xvqzv34747ywr0m7lj4ijsi-libgcrypt-1.6.3/lib/libgcrypt.so.20
#5  0xb73f6a90 in _gcry_private_malloc_secure () from /nix/store/j7d45zhp3xvqzv34747ywr0m7lj4ijsi-libgcrypt-1.6.3/lib/libgcrypt.so.20
#6  0xb73f1fdd in do_malloc.constprop () from /nix/store/j7d45zhp3xvqzv34747ywr0m7lj4ijsi-libgcrypt-1.6.3/lib/libgcrypt.so.20
#7  0xb73f2ba0 in _gcry_malloc_secure () from /nix/store/j7d45zhp3xvqzv34747ywr0m7lj4ijsi-libgcrypt-1.6.3/lib/libgcrypt.so.20
#8  0xb73f0fdb in gcry_malloc_secure () from /nix/store/j7d45zhp3xvqzv34747ywr0m7lj4ijsi-libgcrypt-1.6.3/lib/libgcrypt.so.20
#9  0x080514ae in read_string_full ()
#10 0x080522cf in read_cb ()
#11 0x080525d0 in read_cb ()
#12 0xb753ef05 in g_io_unix_dispatch () from /nix/store/am6cgml4drp6sb687lmyb1i3laihg3pp-glib-2.44.0/lib/libglib-2.0.so.0
#13 0xb74f9767 in g_main_context_dispatch () from /nix/store/am6cgml4drp6sb687lmyb1i3laihg3pp-glib-2.44.0/lib/libglib-2.0.so.0
#14 0xb74f9b28 in g_main_context_iterate.isra () from /nix/store/am6cgml4drp6sb687lmyb1i3laihg3pp-glib-2.44.0/lib/libglib-2.0.so.0
#15 0xb74f9e23 in g_main_loop_run () from /nix/store/am6cgml4drp6sb687lmyb1i3laihg3pp-glib-2.44.0/lib/libglib-2.0.so.0
#16 0x0804e8af in main ()
```
So libgcrypt is messing with us by dropping some capabilities that the process will still be needing later on. This is due to a71f78acf71b4063be1912b8655ce53acb48f24e and the same thing broke cryptsetup in https://github.com/NixOS/nixpkgs/issues/7859 as well. Touching libgcrypt causes a mass rebuild but applying a hack patch to avoid privilege dropping makes it work for me: https://github.com/dezgeg/nixpkgs/commit/96c5e2178e2aa6bac9867c3d79398c281b552c33
