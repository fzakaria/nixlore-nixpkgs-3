From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Skype crashes when using qt4 built with gcc5.3. qt4-xml-patterns needs to be factored out. (was: Skype crash when starting in 16.03-beta)
Date: Sat, 26 Mar 2016 21:08:55 +0000
Message-ID: <14234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14234
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Basic info

To make sure that we are on the same page:
- Kernel: Linux beta 4.4.5 #1-NixOS SMP Wed Mar 9 23:35:58 UTC 2016 x86_64 GNU/Linux
- System: 16.03.280.531baf8 (Emu)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.03.280.531baf8
## Describe your issue here

Skype crashes on startup on my box running nixos-16.03-beta channel. I also encounter the same issue when `nix-build`ing Skype under a more recent nixos-16.03-beta-small (16.03-beta-345-g06efe48).

Attempting `nix-build -A skype` on a recent master (15.09-beta-11623-g0e977f6), however, results in a Skype that runs OK.
### Expected result

Skype to start normally.
### Actual result
```
rycee@beta:~$ skype
/home/rycee/.nix-profile/bin/skype: line 3:  8548 Aborted                 /nix/store/1ivsxahbxkb4nxkwvy3xg5ki86c416d7-skype-4.3.0.37/libexec/skype/skype --resources=/nix/store/1ivsxahbxkb4nxkwvy3xg5ki86c416d7-skype-4.3.0.37/libexec/skype "$@"
rycee@beta (✗ 134):~$ nix-shell -p gdb

[nix-shell:~]$ gdb /nix/store/1ivsxahbxkb4nxkwvy3xg5ki86c416d7-skype-4.3.0.37/libexec/skype/skype
GNU gdb (GDB) 7.11
Copyright (C) 2016 Free Software Foundation, Inc.
License GPLv3+: GNU GPL version 3 or later <http://gnu.org/licenses/gpl.html>
This is free software: you are free to change and redistribute it.
There is NO WARRANTY, to the extent permitted by law.  Type "show copying"
and "show warranty" for details.
This GDB was configured as "x86_64-pc-linux-gnu".
Type "show configuration" for configuration details.
For bug reporting instructions, please see:
<http://www.gnu.org/software/gdb/bugs/>.
Find the GDB manual and other documentation resources online at:
<http://www.gnu.org/software/gdb/documentation/>.
For help, type "help".
Type "apropos word" to search for commands related to "word"...
Reading symbols from /nix/store/1ivsxahbxkb4nxkwvy3xg5ki86c416d7-skype-4.3.0.37/libexec/skype/skype...(no debugging symbols found)...done.
(gdb) run --resources=/nix/store/1ivsxahbxkb4nxkwvy3xg5ki86c416d7-skype-4.3.0.37/libexec/skype
Starting program: /nix/store/1ivsxahbxkb4nxkwvy3xg5ki86c416d7-skype-4.3.0.37/libexec/skype/skype --resources=/nix/store/1ivsxahbxkb4nxkwvy3xg5ki86c416d7-skype-4.3.0.37/libexec/skype
[Thread debugging using libthread_db enabled]
Using host libthread_db library "/nix/store/h1vm2sdhphj52p0bhf9si7szviw2km7z-glibc-2.23/lib/libthread_db.so.1".
warning: File "/nix/store/nv6xaxlrg9hbvimd328jdmwwlxlyc6f8-gcc-5.3.0/lib/libstdc++.so.6.0.21-gdb.py" auto-loading has been declined by your `auto-load safe-path' set to "$debugdir:$datadir/auto-load".
To enable execution of this file add
    add-auto-load-safe-path /nix/store/nv6xaxlrg9hbvimd328jdmwwlxlyc6f8-gcc-5.3.0/lib/libstdc++.so.6.0.21-gdb.py
line to your configuration file "/home/rycee/.gdbinit".
To completely disable this security protection add
    set auto-load safe-path /
line to your configuration file "/home/rycee/.gdbinit".
For more information about this security protection see the
"Auto-loading safe path" section in the GDB manual.  E.g., run from the shell:
    info "(gdb)Auto-loading safe path"
[New Thread 0xf22f3b40 (LWP 9809)]
[New Thread 0xf18ffb40 (LWP 9810)]
[New Thread 0xf0effb40 (LWP 9811)]
[New Thread 0xf04ffb40 (LWP 9812)]
[New Thread 0xefaffb40 (LWP 9813)]
[New Thread 0xef0ffb40 (LWP 9814)]
[New Thread 0xee6ffb40 (LWP 9815)]
[New Thread 0xedefeb40 (LWP 9816)]
[New Thread 0xed4ffb40 (LWP 9817)]
[New Thread 0xeccfeb40 (LWP 9818)]
[New Thread 0xec4fdb40 (LWP 9819)]
[New Thread 0xebcfcb40 (LWP 9820)]
[New Thread 0xeb4fbb40 (LWP 9821)]
[New Thread 0xeacfab40 (LWP 9822)]
[New Thread 0xea2ffb40 (LWP 9823)]
[New Thread 0xe9afeb40 (LWP 9824)]
[New Thread 0xe92fdb40 (LWP 9825)]
[New Thread 0xe8afcb40 (LWP 9826)]
[New Thread 0xe82fbb40 (LWP 9827)]
[New Thread 0xe79fab40 (LWP 9828)]
[New Thread 0xe71f9b40 (LWP 9829)]
[New Thread 0xe69f8b40 (LWP 9830)]

Thread 1 "skype" received signal SIGSEGV, Segmentation fault.
0xf75acf2f in ?? ()
   from /nix/store/vfp7n6fi4q1g9w2gkvawycmzrlql4wpl-qt-4.8.7/lib/libQtWebKit.so.4
(gdb) backtrace 
#0  0xf75acf2f in ?? ()
   from /nix/store/vfp7n6fi4q1g9w2gkvawycmzrlql4wpl-qt-4.8.7/lib/libQtWebKit.so.4
#1  0xf75aca4e in ?? ()
   from /nix/store/vfp7n6fi4q1g9w2gkvawycmzrlql4wpl-qt-4.8.7/lib/libQtWebKit.so.4
#2  0xf6c066c4 in ?? ()
   from /nix/store/vfp7n6fi4q1g9w2gkvawycmzrlql4wpl-qt-4.8.7/lib/libQtWebKit.so.4
#3  0xf6d4e50d in ?? ()
   from /nix/store/vfp7n6fi4q1g9w2gkvawycmzrlql4wpl-qt-4.8.7/lib/libQtWebKit.so.4
#4  0xf6d95c34 in ?? ()
   from /nix/store/vfp7n6fi4q1g9w2gkvawycmzrlql4wpl-qt-4.8.7/lib/libQtWebKit.so.4
#5  0xf6d95c78 in ?? ()
   from /nix/store/vfp7n6fi4q1g9w2gkvawycmzrlql4wpl-qt-4.8.7/lib/libQtWebKit.so.4
#6  0xf6d6ea6c in ?? ()
   from /nix/store/vfp7n6fi4q1g9w2gkvawycmzrlql4wpl-qt-4.8.7/lib/libQtWebKit.so.4
#7  0xf6d810a5 in ?? ()
   from /nix/store/vfp7n6fi4q1g9w2gkvawycmzrlql4wpl-qt-4.8.7/lib/libQtWebKit.so.4
#8  0xf6d93610 in ?? ()
   from /nix/store/vfp7n6fi4q1g9w2gkvawycmzrlql4wpl-qt-4.8.7/lib/libQtWebKit.so.4
#9  0xf6dbd540 in ?? ()
   from /nix/store/vfp7n6fi4q1g9w2gkvawycmzrlql4wpl-qt-4.8.7/lib/libQtWebKit.so.4
#10 0xf6dd958b in ?? ()
   from /nix/store/vfp7n6fi4q1g9w2gkvawycmzrlql4wpl-qt-4.8.7/lib/libQtWebKit.so.4
#11 0xf6f22812 in ?? ()
   from /nix/store/vfp7n6fi4q1g9w2gkvawycmzrlql4wpl-qt-4.8.7/lib/libQtWebKit.so.4
#12 0xf6f22937 in ?? ()
   from /nix/store/vfp7n6fi4q1g9w2gkvawycmzrlql4wpl-qt-4.8.7/lib/libQtWebKit.so.4
#13 0xf6da86e8 in ?? ()
   from /nix/store/vfp7n6fi4q1g9w2gkvawycmzrlql4wpl-qt-4.8.7/lib/libQtWebKit.so.4
#14 0xf74d1299 in ?? ()
   from /nix/store/vfp7n6fi4q1g9w2gkvawycmzrlql4wpl-qt-4.8.7/lib/libQtWebKit.so.4
#15 0xf74d24a9 in ?? ()
   from /nix/store/vfp7n6fi4q1g9w2gkvawycmzrlql4wpl-qt-4.8.7/lib/libQtWebKit.so.4
#16 0xf6f699b0 in ?? ()
   from /nix/store/vfp7n6fi4q1g9w2gkvawycmzrlql4wpl-qt-4.8.7/lib/libQtWebKit.so.4
#17 0xf6f6a718 in ?? ()
   from /nix/store/vfp7n6fi4q1g9w2gkvawycmzrlql4wpl-qt-4.8.7/lib/libQtWebKit.so.4
#18 0xf6f6647f in ?? ()
   from /nix/store/vfp7n6fi4q1g9w2gkvawycmzrlql4wpl-qt-4.8.7/lib/libQtWebKit.so.4
#19 0xf6f66694 in ?? ()
   from /nix/store/vfp7n6fi4q1g9w2gkvawycmzrlql4wpl-qt-4.8.7/lib/libQtWebKit.so.4
#20 0xf6f495a8 in ?? ()
   from /nix/store/vfp7n6fi4q1g9w2gkvawycmzrlql4wpl-qt-4.8.7/lib/libQtWebKit.so.4
#21 0xf6f4a789 in ?? ()
   from /nix/store/vfp7n6fi4q1g9w2gkvawycmzrlql4wpl-qt-4.8.7/lib/libQtWebKit.so.4
---Type <return> to continue, or q <return> to quit---
#22 0xf7476337 in ?? ()
   from /nix/store/vfp7n6fi4q1g9w2gkvawycmzrlql4wpl-qt-4.8.7/lib/libQtWebKit.so.4
#23 0xf6ff13bc in ?? ()
   from /nix/store/vfp7n6fi4q1g9w2gkvawycmzrlql4wpl-qt-4.8.7/lib/libQtWebKit.so.4
#24 0xf6fe8fd5 in ?? ()
   from /nix/store/vfp7n6fi4q1g9w2gkvawycmzrlql4wpl-qt-4.8.7/lib/libQtWebKit.so.4
#25 0xf6c658cc in ?? ()
   from /nix/store/vfp7n6fi4q1g9w2gkvawycmzrlql4wpl-qt-4.8.7/lib/libQtWebKit.so.4
#26 0xf6fe9e1d in ?? ()
   from /nix/store/vfp7n6fi4q1g9w2gkvawycmzrlql4wpl-qt-4.8.7/lib/libQtWebKit.so.4
#27 0xf70123e9 in ?? ()
   from /nix/store/vfp7n6fi4q1g9w2gkvawycmzrlql4wpl-qt-4.8.7/lib/libQtWebKit.so.4
#28 0xf7023fb9 in ?? ()
   from /nix/store/vfp7n6fi4q1g9w2gkvawycmzrlql4wpl-qt-4.8.7/lib/libQtWebKit.so.4
#29 0xf7014287 in ?? ()
   from /nix/store/vfp7n6fi4q1g9w2gkvawycmzrlql4wpl-qt-4.8.7/lib/libQtWebKit.so.4
#30 0xf70232bc in ?? ()
   from /nix/store/vfp7n6fi4q1g9w2gkvawycmzrlql4wpl-qt-4.8.7/lib/libQtWebKit.so.4
#31 0xf7245b75 in ?? ()
   from /nix/store/vfp7n6fi4q1g9w2gkvawycmzrlql4wpl-qt-4.8.7/lib/libQtWebKit.so.4
#32 0xf7247de2 in ?? ()
   from /nix/store/vfp7n6fi4q1g9w2gkvawycmzrlql4wpl-qt-4.8.7/lib/libQtWebKit.so.4
#33 0xf7248bdd in ?? ()
   from /nix/store/vfp7n6fi4q1g9w2gkvawycmzrlql4wpl-qt-4.8.7/lib/libQtWebKit.so.4
#34 0xf7248c85 in ?? ()
   from /nix/store/vfp7n6fi4q1g9w2gkvawycmzrlql4wpl-qt-4.8.7/lib/libQtWebKit.so.4
#35 0xf7249033 in ?? ()
   from /nix/store/vfp7n6fi4q1g9w2gkvawycmzrlql4wpl-qt-4.8.7/lib/libQtWebKit.so.4
#36 0xf7249369 in ?? ()
   from /nix/store/vfp7n6fi4q1g9w2gkvawycmzrlql4wpl-qt-4.8.7/lib/libQtWebKit.so.4
#37 0xf57ba50b in QMetaObject::activate(QObject*, QMetaObject const*, int, void**) ()
   from /nix/store/vfp7n6fi4q1g9w2gkvawycmzrlql4wpl-qt-4.8.7/lib/libQtCore.so.4
#38 0xf580aae2 in QIODevice::readyRead() ()
   from /nix/store/vfp7n6fi4q1g9w2gkvawycmzrlql4wpl-qt-4.8.7/lib/libQtCore.so.4
#39 0xf580ac30 in ?? ()
   from /nix/store/vfp7n6fi4q1g9w2gkvawycmzrlql4wpl-qt-4.8.7/lib/libQtCore.so.4
#40 0xf57b854a in QMetaCallEvent::placeMetaCall(QObject*) ()
   from /nix/store/vfp7n6fi4q1g9w2gkvawycmzrlql4wpl-qt-4.8.7/lib/libQtCore.so.4
#41 0xf57c02a1 in QObject::event(QEvent*) ()
   from /nix/store/vfp7n6fi4q1g9w2gkvawycmzrlql4wpl-qt-4.8.7/lib/libQtCore.so.4
#42 0xf5bcca9a in QApplicationPrivate::notify_helper(QObject*, QEvent*) ()
   from /nix/store/vfp7n6fi4q1g9w2gkvawycmzrlql4wpl-qt-4.8.7/lib/libQtGui.so.4
#43 0xf5bd37f4 in QApplication::notify(QObject*, QEvent*) ()
   from /nix/store/vfp7n6fi4q1g9w2gkvawycmzrlql4wpl-qt-4.8.7/lib/libQtGui.so.4
#44 0xf57a5ffc in QCoreApplication::notifyInternal(QObject*, QEvent*) ()
   from /nix/store/vfp7n6fi4q1g9w2gkvawycmzrlql4wpl-qt-4.8.7/lib/libQtCore.so.4
#45 0xf57a9599 in QCoreApplicationPrivate::sendPostedEvents(QObject*, int, QThreadData*) ()
   from /nix/store/vfp7n6fi4q1g9w2gkvawycmzrlql4wpl-qt-4.8.7/lib/libQtCore.so.4
#46 0xf57a98c5 in QCoreApplication::sendPostedEvents(QObject*, int) ()
---Type <return> to continue, or q <return> to quit---
   from /nix/store/vfp7n6fi4q1g9w2gkvawycmzrlql4wpl-qt-4.8.7/lib/libQtCore.so.4
#47 0xf57d6793 in ?? ()
   from /nix/store/vfp7n6fi4q1g9w2gkvawycmzrlql4wpl-qt-4.8.7/lib/libQtCore.so.4
#48 0xf4ac8239 in g_main_context_dispatch ()
   from /nix/store/51cmkc0dqwkp8ljzk8dcmb86nr9lhi4s-glib-2.46.2/lib/libglib-2.0.so.0
#49 0xf4ac84b9 in g_main_context_iterate.isra ()
   from /nix/store/51cmkc0dqwkp8ljzk8dcmb86nr9lhi4s-glib-2.46.2/lib/libglib-2.0.so.0
#50 0xf4ac8584 in g_main_context_iteration ()
   from /nix/store/51cmkc0dqwkp8ljzk8dcmb86nr9lhi4s-glib-2.46.2/lib/libglib-2.0.so.0
#51 0xf57d68e5 in QEventDispatcherGlib::processEvents(QFlags<QEventLoop::ProcessEventsFlag>) ()
   from /nix/store/vfp7n6fi4q1g9w2gkvawycmzrlql4wpl-qt-4.8.7/lib/libQtCore.so.4
#52 0xf5c7d279 in ?? ()
   from /nix/store/vfp7n6fi4q1g9w2gkvawycmzrlql4wpl-qt-4.8.7/lib/libQtGui.so.4
#53 0xf57a47d3 in QEventLoop::processEvents(QFlags<QEventLoop::ProcessEventsFlag>) ()
   from /nix/store/vfp7n6fi4q1g9w2gkvawycmzrlql4wpl-qt-4.8.7/lib/libQtCore.so.4
#54 0xf57a4b0e in QEventLoop::exec(QFlags<QEventLoop::ProcessEventsFlag>) ()
   from /nix/store/vfp7n6fi4q1g9w2gkvawycmzrlql4wpl-qt-4.8.7/lib/libQtCore.so.4
#55 0xf57aa87b in QCoreApplication::exec() ()
   from /nix/store/vfp7n6fi4q1g9w2gkvawycmzrlql4wpl-qt-4.8.7/lib/libQtCore.so.4
#56 0xf5bcaff4 in QApplication::exec() ()
   from /nix/store/vfp7n6fi4q1g9w2gkvawycmzrlql4wpl-qt-4.8.7/lib/libQtGui.so.4
#57 0x5680387b in ?? ()
#58 0xf52a36a3 in __libc_start_main ()
   from /nix/store/8jb07ajca86wfrp6ssni8n2fxzmsf2qf-glibc-2.23/lib/libc.so.6
#59 0x567f6739 in ?? ()
(gdb) quit
A debugging session is active.

    Inferior 1 [process 9805] will be killed.

Quit anyway? (y or n) y

[nix-shell:~]$
```
### Steps to reproduce
```
rycee@beta:~/devel/nixpkgs$ git checkout -b skype-crash 06efe48
Switched to a new branch 'skype-crash'
rycee@beta:~/devel/nixpkgs$ nix-build -A skype
/nix/store/9sf2y7mm5k2b0xj7fam07dx624cngvjj-skype-4.3.0.37
rycee@beta:~/devel/nixpkgs$ ./result/bin/skype
./result/bin/skype: line 3: 10558 Aborted                 /nix/store/9sf2y7mm5k2b0xj7fam07dx624cngvjj-skype-4.3.0.37/libexec/skype/skype --resources=/nix/store/9sf2y7mm5k2b0xj7fam07dx624cngvjj-skype-4.3.0.37/libexec/skype "$@"
rycee@beta (✗ 134):~/devel/nixpkgs$ 
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14234
