From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] gstreamer 1.16.1
Date: Thu, 14 Nov 2019 02:27:18 +0000
Message-ID: <70690.c553694896@nixpkgs.nixlore.dev>
In-Reply-To: <70690@nixpkgs.nixlore.dev>
References: <70690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70690#issuecomment-553694896
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, good linking error on darwin:

```
[399/680] Linking target ext/aalib/libgstaasink.dylib.
FAILED: ext/aalib/libgstaasink.dylib
/nix/store/x7z7hy6k9dgq1lw02bvd73y9qvqnzfny-clang-wrapper-7.1.0/bin/cc  -o ext/aalib/libgstaasink.dylib 'ext/aalib/e5079de@@gstaasink@sha/gstaasink.c.o' -Wl,-dead_strip_dylibs -Wl,-headerpad_max_install_names -shared -install_name @rpath/libgstaasink.dylib /nix/store/lm8zs7vi27zpjf3inlpjksz7ydafsq6r-gst-plugins-base-1.16.1/lib/libgstvideo-1.0.dylib /nix/store/f20wqw4jb84vwnpi2ampwcy5pv9bvg13-gstreamer-1.16.1/lib/libgstbase-1.0.dylib /nix/store/f20wqw4jb84vwnpi2ampwcy5pv9bvg13-gstreamer-1.16.1/lib/libgstreamer-1.0.dylib /nix/store/7zgjfr8sw11dmcq7q4dm6r6c4mv1cppv-glib-2.62.2/lib/libgobject-2.0.dylib /nix/store/7zgjfr8sw11dmcq7q4dm6r6c4mv1cppv-glib-2.62.2/lib/libglib-2.0.dylib -laa
Undefined symbols for architecture x86_64:
  "_cbreak", referenced from:
      _curses_init in libaa.a(aacurkbd.o)
  "_curs_set", referenced from:
      _curses_cursor in libaa.a(aacurses.o)
  "_echo", referenced from:
      _curses_uninit in libaa.a(aacurkbd.o)
  "_endwin", referenced from:
      _curses_uninit in libaa.a(aacurses.o)
      _curses_getsize in libaa.a(aacurses.o)
      _curses_uninit in libaa.a(aacurkbd.o)
  "_initscr", referenced from:
      _curses_init in libaa.a(aacurses.o)
      _curses_init in libaa.a(aacurkbd.o)
  "_intrflush", referenced from:
      _curses_init in libaa.a(aacurses.o)
      _curses_uninit in libaa.a(aacurses.o)
      _curses_getsize in libaa.a(aacurses.o)
      _curses_uninit in libaa.a(aacurkbd.o)
  "_keypad", referenced from:
      _curses_init in libaa.a(aacurkbd.o)
      _curses_uninit in libaa.a(aacurkbd.o)
  "_nl", referenced from:
      _curses_uninit in libaa.a(aacurkbd.o)
  "_nocbreak", referenced from:
      _curses_uninit in libaa.a(aacurkbd.o)
  "_nodelay", referenced from:
      _curses_uninit in libaa.a(aacurkbd.o)
      _curses_getchar in libaa.a(aacurkbd.o)
  "_noecho", referenced from:
      _curses_init in libaa.a(aacurkbd.o)
  "_nonl", referenced from:
      _curses_init in libaa.a(aacurkbd.o)
  "_stdscr", referenced from:
      _curses_init in libaa.a(aacurses.o)
      _curses_uninit in libaa.a(aacurses.o)
      _curses_getsize in libaa.a(aacurses.o)
      _curses_setattr in libaa.a(aacurses.o)
      _curses_print in libaa.a(aacurses.o)
      _curses_gotoxy in libaa.a(aacurses.o)
      _curses_flush in libaa.a(aacurses.o)
      ...
  "_termattrs", referenced from:
      _curses_init in libaa.a(aacurses.o)
  "_waddnstr", referenced from:
      _curses_print in libaa.a(aacurses.o)
  "_wclear", referenced from:
      _curses_uninit in libaa.a(aacurses.o)
      _curses_getsize in libaa.a(aacurses.o)
      _curses_uninit in libaa.a(aacurkbd.o)
  "_wgetch", referenced from:
      _curses_getchar in libaa.a(aacurkbd.o)
  "_wmove", referenced from:
      _curses_gotoxy in libaa.a(aacurses.o)
  "_wrefresh", referenced from:
      _curses_uninit in libaa.a(aacurses.o)
      _curses_getsize in libaa.a(aacurses.o)
      _curses_flush in libaa.a(aacurses.o)
      _curses_uninit in libaa.a(aacurkbd.o)
ld: symbol(s) not found for architecture x86_64
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
ninja: build stopped: subcommand failed.
```
