From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: network-manager-applet does not prompt for wifi passphrase when selecting a new network
Date: Wed, 18 Apr 2018 01:03:36 +0000
Message-ID: <38967.c382209157@nixpkgs.nixlore.dev>
In-Reply-To: <38967@nixpkgs.nixlore.dev>
References: <38967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38967#issuecomment-382209157
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Other threads](https://sourceware.org/gdb/onlinedocs/gdb/Threads.html) are completely useless:

GDB session
```
(gdb) c
Continuing.
[Thread 0x7f0b6eb43700 (LWP 1023) exited]
[New Thread 0x7f0b6eb43700 (LWP 1128)]

Thread 1 ".nm-applet-wrap" received signal SIGTRAP, Trace/breakpoint trap.
0x00007f0b88662321 in _g_log_abort () from /nix/store/dqlc8y4phlg1hmdbwkhqfwhnxcac88d1-glib-2.56.0/lib/libglib-2.0.so.0
(gdb) info threads
  Id   Target Id         Frame 
* 1    Thread 0x7f0b8ab0b9c0 (LWP 962) ".nm-applet-wrap" 0x00007f0b88662321 in _g_log_abort () from /nix/store/dqlc8y4phlg1hmdbwkhqfwhnxcac88d1-glib-2.56.0/lib/libglib-2.0.so.0
  2    Thread 0x7f0b75887700 (LWP 981) "gmain" 0x00007f0b874f0a91 in __GI___poll (fds=0x26f7560, nfds=1, timeout=-1) at ../sysdeps/unix/sysv/linux/poll.c:29
  3    Thread 0x7f0b75086700 (LWP 982) "gdbus" 0x00007f0b874f0a91 in __GI___poll (fds=0x2708a20, nfds=3, timeout=-1) at ../sysdeps/unix/sysv/linux/poll.c:29
  4    Thread 0x7f0b6f54b700 (LWP 992) "dconf worker" 0x00007f0b874f0a91 in __GI___poll (fds=0x7f0b64001320, nfds=1, timeout=-1) at ../sysdeps/unix/sysv/linux/poll.c:29
  6    Thread 0x7f0b6eb43700 (LWP 1128) "pool" syscall () at ../sysdeps/unix/sysv/linux/x86_64/syscall.S:38
(gdb) thread 
apply  find   name   
(gdb) bt
#0  0x00007f0b88662321 in _g_log_abort () from /nix/store/dqlc8y4phlg1hmdbwkhqfwhnxcac88d1-glib-2.56.0/lib/libglib-2.0.so.0
#1  0x00007f0b8866334c in g_log_default_handler () from /nix/store/dqlc8y4phlg1hmdbwkhqfwhnxcac88d1-glib-2.56.0/lib/libglib-2.0.so.0
#2  0x00007f0b886635dd in g_logv () from /nix/store/dqlc8y4phlg1hmdbwkhqfwhnxcac88d1-glib-2.56.0/lib/libglib-2.0.so.0
#3  0x00007f0b8866374f in g_log () from /nix/store/dqlc8y4phlg1hmdbwkhqfwhnxcac88d1-glib-2.56.0/lib/libglib-2.0.so.0
#4  0x00007f0b87ed9f5e in _secret_util_strip_remote_error (error=0x7ffd34b7acc8) at libsecret/secret-util.c:128
#5  0x00007f0b87ed9fa8 in _secret_util_propagate_error (async=async@entry=0x28a1f20, error=error@entry=0x7ffd34b7acc8) at libsecret/secret-util.c:113
#6  0x00007f0b87ed63f8 in secret_service_search_for_dbus_paths_finish (self=<optimized out>, result=result@entry=0x28a1f20, unlocked=unlocked@entry=0x7ffd34b7acd0, locked=locked@entry=0x0, 
    error=error@entry=0x7ffd34b7acc8) at libsecret/secret-paths.c:583
#7  0x00007f0b87ecb8ac in on_delete_searched (source=0x270a2a0, result=0x28a1f20, user_data=<optimized out>) at libsecret/secret-methods.c:1627
#8  0x00007f0b88bf5b76 in g_simple_async_result_complete () from /nix/store/dqlc8y4phlg1hmdbwkhqfwhnxcac88d1-glib-2.56.0/lib/libgio-2.0.so.0
#9  0x00007f0b87ed3d33 in on_search_items_complete (source=0x270a2a0, result=0x7f0b68004440, user_data=<optimized out>) at libsecret/secret-paths.c:316
#10 0x00007f0b88c07c13 in g_task_return_now () from /nix/store/dqlc8y4phlg1hmdbwkhqfwhnxcac88d1-glib-2.56.0/lib/libgio-2.0.so.0
#11 0x00007f0b88c08636 in g_task_return () from /nix/store/dqlc8y4phlg1hmdbwkhqfwhnxcac88d1-glib-2.56.0/lib/libgio-2.0.so.0
#12 0x00007f0b88c46fc9 in reply_cb () from /nix/store/dqlc8y4phlg1hmdbwkhqfwhnxcac88d1-glib-2.56.0/lib/libgio-2.0.so.0
#13 0x00007f0b88c07c13 in g_task_return_now () from /nix/store/dqlc8y4phlg1hmdbwkhqfwhnxcac88d1-glib-2.56.0/lib/libgio-2.0.so.0
#14 0x00007f0b88c08636 in g_task_return () from /nix/store/dqlc8y4phlg1hmdbwkhqfwhnxcac88d1-glib-2.56.0/lib/libgio-2.0.so.0
#15 0x00007f0b88c3bae9 in g_dbus_connection_call_done () from /nix/store/dqlc8y4phlg1hmdbwkhqfwhnxcac88d1-glib-2.56.0/lib/libgio-2.0.so.0
#16 0x00007f0b88c07c13 in g_task_return_now () from /nix/store/dqlc8y4phlg1hmdbwkhqfwhnxcac88d1-glib-2.56.0/lib/libgio-2.0.so.0
#17 0x00007f0b88c07c49 in complete_in_idle_cb () from /nix/store/dqlc8y4phlg1hmdbwkhqfwhnxcac88d1-glib-2.56.0/lib/libgio-2.0.so.0
#18 0x00007f0b8865c7e5 in g_main_context_dispatch () from /nix/store/dqlc8y4phlg1hmdbwkhqfwhnxcac88d1-glib-2.56.0/lib/libglib-2.0.so.0
#19 0x00007f0b8865cbb0 in g_main_context_iterate.isra () from /nix/store/dqlc8y4phlg1hmdbwkhqfwhnxcac88d1-glib-2.56.0/lib/libglib-2.0.so.0
#20 0x00007f0b8865cc3c in g_main_context_iteration () from /nix/store/dqlc8y4phlg1hmdbwkhqfwhnxcac88d1-glib-2.56.0/lib/libglib-2.0.so.0
#21 0x00007f0b88c1d95d in g_application_run () from /nix/store/dqlc8y4phlg1hmdbwkhqfwhnxcac88d1-glib-2.56.0/lib/libgio-2.0.so.0
#22 0x00000000004108c7 in main (argc=<optimized out>, argv=<optimized out>) at ../src/main.c:81
(gdb) thread 2
[Switching to thread 2 (Thread 0x7f0b75887700 (LWP 981))]
#0  0x00007f0b874f0a91 in __GI___poll (fds=0x26f7560, nfds=1, timeout=-1) at ../sysdeps/unix/sysv/linux/poll.c:29
29	in ../sysdeps/unix/sysv/linux/poll.c
(gdb) bt
#0  0x00007f0b874f0a91 in __GI___poll (fds=0x26f7560, nfds=1, timeout=-1) at ../sysdeps/unix/sysv/linux/poll.c:29
#1  0x00007f0b8865cb29 in g_main_context_iterate.isra () from /nix/store/dqlc8y4phlg1hmdbwkhqfwhnxcac88d1-glib-2.56.0/lib/libglib-2.0.so.0
#2  0x00007f0b8865cc3c in g_main_context_iteration () from /nix/store/dqlc8y4phlg1hmdbwkhqfwhnxcac88d1-glib-2.56.0/lib/libglib-2.0.so.0
#3  0x00007f0b8865cc81 in glib_worker_main () from /nix/store/dqlc8y4phlg1hmdbwkhqfwhnxcac88d1-glib-2.56.0/lib/libglib-2.0.so.0
#4  0x00007f0b886844f5 in g_thread_proxy () from /nix/store/dqlc8y4phlg1hmdbwkhqfwhnxcac88d1-glib-2.56.0/lib/libglib-2.0.so.0
#5  0x00007f0b877c32a7 in start_thread (arg=0x7f0b75887700) at pthread_create.c:465
#6  0x00007f0b874fa57f in clone () at ../sysdeps/unix/sysv/linux/x86_64/clone.S:95
(gdb) thread 3
[Switching to thread 3 (Thread 0x7f0b75086700 (LWP 982))]
#0  0x00007f0b874f0a91 in __GI___poll (fds=0x2708a20, nfds=3, timeout=-1) at ../sysdeps/unix/sysv/linux/poll.c:29
29	in ../sysdeps/unix/sysv/linux/poll.c
(gdb) bt
#0  0x00007f0b874f0a91 in __GI___poll (fds=0x2708a20, nfds=3, timeout=-1) at ../sysdeps/unix/sysv/linux/poll.c:29
#1  0x00007f0b8865cb29 in g_main_context_iterate.isra () from /nix/store/dqlc8y4phlg1hmdbwkhqfwhnxcac88d1-glib-2.56.0/lib/libglib-2.0.so.0
#2  0x00007f0b8865cec2 in g_main_loop_run () from /nix/store/dqlc8y4phlg1hmdbwkhqfwhnxcac88d1-glib-2.56.0/lib/libglib-2.0.so.0
#3  0x00007f0b88c49a96 in gdbus_shared_thread_func () from /nix/store/dqlc8y4phlg1hmdbwkhqfwhnxcac88d1-glib-2.56.0/lib/libgio-2.0.so.0
#4  0x00007f0b886844f5 in g_thread_proxy () from /nix/store/dqlc8y4phlg1hmdbwkhqfwhnxcac88d1-glib-2.56.0/lib/libglib-2.0.so.0
#5  0x00007f0b877c32a7 in start_thread (arg=0x7f0b75086700) at pthread_create.c:465
#6  0x00007f0b874fa57f in clone () at ../sysdeps/unix/sysv/linux/x86_64/clone.S:95
(gdb) thread 4
[Switching to thread 4 (Thread 0x7f0b6f54b700 (LWP 992))]
#0  0x00007f0b874f0a91 in __GI___poll (fds=0x7f0b64001320, nfds=1, timeout=-1) at ../sysdeps/unix/sysv/linux/poll.c:29
29	in ../sysdeps/unix/sysv/linux/poll.c
(gdb) bt
#0  0x00007f0b874f0a91 in __GI___poll (fds=0x7f0b64001320, nfds=1, timeout=-1) at ../sysdeps/unix/sysv/linux/poll.c:29
#1  0x00007f0b8865cb29 in g_main_context_iterate.isra () from /nix/store/dqlc8y4phlg1hmdbwkhqfwhnxcac88d1-glib-2.56.0/lib/libglib-2.0.so.0
#2  0x00007f0b8865cc3c in g_main_context_iteration () from /nix/store/dqlc8y4phlg1hmdbwkhqfwhnxcac88d1-glib-2.56.0/lib/libglib-2.0.so.0
#3  0x00007f0b6fbe50ed in dconf_gdbus_worker_thread () from /nix/store/rv9vbbp5dapas5i5991ifcvp63ap4l4s-dconf-0.28.0-lib/lib/gio/modules/libdconfsettings.so
#4  0x00007f0b886844f5 in g_thread_proxy () from /nix/store/dqlc8y4phlg1hmdbwkhqfwhnxcac88d1-glib-2.56.0/lib/libglib-2.0.so.0
#5  0x00007f0b877c32a7 in start_thread (arg=0x7f0b6f54b700) at pthread_create.c:465
#6  0x00007f0b874fa57f in clone () at ../sysdeps/unix/sysv/linux/x86_64/clone.S:95
(gdb) thread 6
[Switching to thread 6 (Thread 0x7f0b6eb43700 (LWP 1128))]
#0  syscall () at ../sysdeps/unix/sysv/linux/x86_64/syscall.S:38
38	../sysdeps/unix/sysv/linux/x86_64/syscall.S: No such file or directory.
(gdb) bt
#0  syscall () at ../sysdeps/unix/sysv/linux/x86_64/syscall.S:38
#1  0x00007f0b886a267a in g_cond_wait_until () from /nix/store/dqlc8y4phlg1hmdbwkhqfwhnxcac88d1-glib-2.56.0/lib/libglib-2.0.so.0
#2  0x00007f0b8862fb81 in g_async_queue_pop_intern_unlocked () from /nix/store/dqlc8y4phlg1hmdbwkhqfwhnxcac88d1-glib-2.56.0/lib/libglib-2.0.so.0
#3  0x00007f0b88684e94 in g_thread_pool_thread_proxy () from /nix/store/dqlc8y4phlg1hmdbwkhqfwhnxcac88d1-glib-2.56.0/lib/libglib-2.0.so.0
#4  0x00007f0b886844f5 in g_thread_proxy () from /nix/store/dqlc8y4phlg1hmdbwkhqfwhnxcac88d1-glib-2.56.0/lib/libglib-2.0.so.0
#5  0x00007f0b877c32a7 in start_thread (arg=0x7f0b6eb43700) at pthread_create.c:465
#6  0x00007f0b874fa57f in clone () at ../sysdeps/unix/sysv/linux/x86_64/clone.S:95
```
It would be nice to be able to set break point to `nma_wifi_dialog_new`.
