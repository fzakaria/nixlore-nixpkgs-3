From: "meditans" <meditans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us segfaults at startup
Date: Thu, 02 May 2019 18:59:00 +0000
Message-ID: <60784.c488791228@nixpkgs.nixlore.dev>
In-Reply-To: <60784@nixpkgs.nixlore.dev>
References: <60784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60784#issuecomment-488791228
X-GitHub-Login: meditans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's an useful trace, thanks to @matthewbauer:
```
$ (cd $(dirname $(readlink -f $(command -v zoom-us)))/.. && nix run nixpkgs.gdb -c gdb ./share/zoom-us/zoom)
GNU gdb (GDB) 8.2.1
Copyright (C) 2018 Free Software Foundation, Inc.
License GPLv3+: GNU GPL version 3 or later <http://gnu.org/licenses/gpl.html>
This is free software: you are free to change and redistribute it.
There is NO WARRANTY, to the extent permitted by law.
Type "show copying" and "show warranty" for details.
This GDB was configured as "x86_64-unknown-linux-gnu".
Type "show configuration" for configuration details.
For bug reporting instructions, please see:
<http://www.gnu.org/software/gdb/bugs/>.
Find the GDB manual and other documentation resources online at:
    <http://www.gnu.org/software/gdb/documentation/>.

For help, type "help".
Type "apropos word" to search for commands related to "word"...
Reading symbols from ./share/zoom-us/zoom...
warning: Loadable section ".dynstr" outside of ELF segments
(no debugging symbols found)...done.
(gdb) run
Starting program: /nix/store/hbjs5m97ppp2ddsqfz6lx28r2glcm7bv-zoom-us-2.8.183302.0415/share/zoom-us/zoom 
[Thread debugging using libthread_db enabled]
Using host libthread_db library "/nix/store/681354n3k44r8z90m35hm8945vsp95h1-glibc-2.27/lib/libthread_db.so.1".
warning: File "/nix/store/k4v41as11lyg5rbm80vdxwmbqnbc3a3r-gcc-7.4.0-lib/lib/libstdc++.so.6.0.24-gdb.py" auto-loading has been declined by your `auto-load safe-path' set to "$debugdir:$datadir/auto-load".
To enable execution of this file add
	add-auto-load-safe-path /nix/store/k4v41as11lyg5rbm80vdxwmbqnbc3a3r-gcc-7.4.0-lib/lib/libstdc++.so.6.0.24-gdb.py
line to your configuration file "/home/carlo/.gdbinit".
To completely disable this security protection add
	set auto-load safe-path /
line to your configuration file "/home/carlo/.gdbinit".
For more information about this security protection see the
"Auto-loading safe path" section in the GDB manual.  E.g., run from the shell:
	info "(gdb)Auto-loading safe path"
[Detaching after fork from child process 30483]
zoom started.
[New Thread 0x7fffdf9f3700 (LWP 30484)]

Thread 1 "zoom" received signal SIGSEGV, Segmentation fault.
0x00007fffe0f0e4d8 in ?? ()
   from /nix/store/jj2wmjrm1jq2kqyrc2qwmp3zpflmx5x0-qtbase-5.9.3-bin/lib/qt-5.9/plugins/platforms/../../../../../3f7m3k4f12a9bacacgzjq3szsfrpi2zl-qtbase-5.9.3/lib/libQt5XcbQpa.so.5

```
So it seems that the problem is correlated with the `libQt5` library
