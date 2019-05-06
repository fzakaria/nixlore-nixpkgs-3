From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon session crash after lock or suspend with multi-monitors
Date: Mon, 06 May 2019 19:04:49 +0000
Message-ID: <60082.c489737351@nixpkgs.nixlore.dev>
In-Reply-To: <60082@nixpkgs.nixlore.dev>
References: <60082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60082#issuecomment-489737351
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Starting GNOME Shell under gdb](https://wiki.gnome.org/Projects/GnomeShell/Debugging#Starting_GNOME_Shell_under_gdb)
```
ssh into desktop with same user
nix run nixpkgs.gdb
vim xenv.sh

gnome_session=$(pgrep -u $USER gnome-session)
eval export $(sed 's/\o000/\n/g;' < /proc/$gnome_session/environ | grep DISPLAY)
eval export $(sed 's/\o000/\n/g;' < /proc/$gnome_session/environ | grep XAUTHORITY)
eval export $(sed 's/\o000/\n/g;' < /proc/$gnome_session/environ | grep DBUS_SESSION_BUS_ADDRESS)

. xenv.sh
gdb -p $(pidof gnome-session-binary)
on desktop computer, lock screen
try to get login screen by hitting ENTER and click mouse

(gdb) t a a bt

Thread 4 (Thread 0x7fb364c7e700 (LWP 2217)):
#0  0x00007fb368346501 in poll () from /nix/store/681354n3k44r8z90m35hm8945vsp95h1-glibc-2.27/lib/libc.so.6
#1  0x00007fb3685b92de in g_main_context_iterate.isra () from /nix/store/vfbzpdwyiy0ygmc92af0zgj3m0s6shaw-glib-2.58.2/lib/libglib-2.0.so.0
#2  0x00007fb3685b95ac in g_main_context_iteration () from /nix/store/vfbzpdwyiy0ygmc92af0zgj3m0s6shaw-glib-2.58.2/lib/libglib-2.0.so.0
#3  0x00007fb366952d2d in dconf_gdbus_worker_thread () from /nix/store/b1g88az9msk5jnq64zyy415kcwyv3bjm-dconf-0.30.1-lib/lib/gio/modules/libdconfsettings.so
#4  0x00007fb3685ec295 in g_thread_proxy () from /nix/store/vfbzpdwyiy0ygmc92af0zgj3m0s6shaw-glib-2.58.2/lib/libglib-2.0.so.0
#5  0x00007fb368176ef7 in start_thread () from /nix/store/681354n3k44r8z90m35hm8945vsp95h1-glibc-2.27/lib/libpthread.so.0
#6  0x00007fb36835022f in clone () from /nix/store/681354n3k44r8z90m35hm8945vsp95h1-glibc-2.27/lib/libc.so.6

Thread 3 (Thread 0x7fb365cd0700 (LWP 2197)):
#0  0x00007fb368346501 in poll () from /nix/store/681354n3k44r8z90m35hm8945vsp95h1-glibc-2.27/lib/libc.so.6
#1  0x00007fb3685b92de in g_main_context_iterate.isra () from /nix/store/vfbzpdwyiy0ygmc92af0zgj3m0s6shaw-glib-2.58.2/lib/libglib-2.0.so.0
#2  0x00007fb3685b98e2 in g_main_loop_run () from /nix/store/vfbzpdwyiy0ygmc92af0zgj3m0s6shaw-glib-2.58.2/lib/libglib-2.0.so.0
#3  0x00007fb36880e3f6 in gdbus_shared_thread_func () from /nix/store/vfbzpdwyiy0ygmc92af0zgj3m0s6shaw-glib-2.58.2/lib/libgio-2.0.so.0
#4  0x00007fb3685ec295 in g_thread_proxy () from /nix/store/vfbzpdwyiy0ygmc92af0zgj3m0s6shaw-glib-2.58.2/lib/libglib-2.0.so.0
#5  0x00007fb368176ef7 in start_thread () from /nix/store/681354n3k44r8z90m35hm8945vsp95h1-glibc-2.27/lib/libpthread.so.0
#6  0x00007fb36835022f in clone () from /nix/store/681354n3k44r8z90m35hm8945vsp95h1-glibc-2.27/lib/libc.so.6

Thread 2 (Thread 0x7fb3664d1700 (LWP 2196)):
#0  0x00007fb368346501 in poll () from /nix/store/681354n3k44r8z90m35hm8945vsp95h1-glibc-2.27/lib/libc.so.6
#1  0x00007fb3685b92de in g_main_context_iterate.isra () from /nix/store/vfbzpdwyiy0ygmc92af0zgj3m0s6shaw-glib-2.58.2/lib/libglib-2.0.so.0
#2  0x00007fb3685b95ac in g_main_context_iteration () from /nix/store/vfbzpdwyiy0ygmc92af0zgj3m0s6shaw-glib-2.58.2/lib/libglib-2.0.so.0
#3  0x00007fb3685b95f1 in glib_worker_main () from /nix/store/vfbzpdwyiy0ygmc92af0zgj3m0s6shaw-glib-2.58.2/lib/libglib-2.0.so.0
#4  0x00007fb3685ec295 in g_thread_proxy () from /nix/store/vfbzpdwyiy0ygmc92af0zgj3m0s6shaw-glib-2.58.2/lib/libglib-2.0.so.0
#5  0x00007fb368176ef7 in start_thread () from /nix/store/681354n3k44r8z90m35hm8945vsp95h1-glibc-2.27/lib/libpthread.so.0
#6  0x00007fb36835022f in clone () from /nix/store/681354n3k44r8z90m35hm8945vsp95h1-glibc-2.27/lib/libc.so.6

Thread 1 (Thread 0x7fb36695b340 (LWP 2133)):
#0  0x00007fb368346501 in poll () from /nix/store/681354n3k44r8z90m35hm8945vsp95h1-glibc-2.27/lib/libc.so.6
#1  0x00007fb3685b92de in g_main_context_iterate.isra () from /nix/store/vfbzpdwyiy0ygmc92af0zgj3m0s6shaw-glib-2.58.2/lib/libglib-2.0.so.0
#2  0x00007fb3685b98e2 in g_main_loop_run () from /nix/store/vfbzpdwyiy0ygmc92af0zgj3m0s6shaw-glib-2.58.2/lib/libglib-2.0.so.0
#3  0x000000000040bf32 in main ()
(gdb) call gjs_dumpstack ()
No symbol table is loaded.  Use the "file" command.
```
@worldofpeace This output is probably not helpful :/
