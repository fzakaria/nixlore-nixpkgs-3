From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: termite doesn't build on 15.06
Date: Tue, 02 Jun 2015 22:29:45 +0000
Message-ID: <8141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8141
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the end it says it cannot build vte, but that does install on it's own.

The end of the build:

```
config.status: creating vte-2.91.pc
config.status: creating glade/vte-2.91.xml.in
config.status: creating config.h
config.status: executing depfiles commands
config.status: executing libtool commands
config.status: executing default-1 commands
config.status: executing po/stamp-it commands

## -------------- ##
## Configuration. ##
## -------------- ##

Configuration for libvte 0.40.0 for gtk+-3.0
    GNUTLS: yes
    Installing Glade catalogue: no
    Debugging: no
    Introspection: yes
        Vala bindings: yes
        Test application: yes
    PTY helper: no
building
make flags: SHELL=/nix/store/nshgh2svh4a5z1vqfvbqq2dnvgfq59ka-bash-4.3-p33/bin/bash    
make  all-recursive
make[1]: Entering directory '/tmp/nix-build-vte-0.40.0.drv-0/vte-0.40.0'
Making all in src
make[2]: Entering directory '/tmp/nix-build-vte-0.40.0.drv-0/vte-0.40.0/src'
  GEN      box_drawing.h
  GEN      marshal.c
  GEN      marshal.h
  GEN      vtetypebuiltins.c
  GEN      stamp-vtetypebuiltins.h
  GEN      vteresources.c
make  all-am
make[3]: Entering directory '/tmp/nix-build-vte-0.40.0.drv-0/vte-0.40.0/src'
  CC       libvte_2_91_la-caps.lo
  CC       libvte_2_91_la-debug.lo
  CC       libvte_2_91_la-iso2022.lo
  CC       libvte_2_91_la-keymap.lo
  CC       libvte_2_91_la-matcher.lo
  CC       libvte_2_91_la-pty.lo
  CC       libvte_2_91_la-ring.lo
In file included from ring.h:29:0,
                 from ring.c:24:
vterowdata.h:86:1: warning: packed attribute is unnecessary for '_VteCell' [-Wpacked]
 } VteCell;
 ^
  CC       libvte_2_91_la-table.lo
  CC       libvte_2_91_la-vte.lo
In file included from ring.h:29:0,
                 from vte-private.h:49,
                 from vte.c:33:
vterowdata.h:86:1: warning: packed attribute is unnecessary for '_VteCell' [-Wpacked]
 } VteCell;
 ^
vte.c: In function 'vte_terminal_emit_adjustment_changed':
vte.c:1742:15: warning: comparing floating point with == or != is unsafe [-Wfloat-equal]
   if (current != v) {
               ^
vte.c:1755:15: warning: comparing floating point with == or != is unsafe [-Wfloat-equal]
   if (current != v) {
               ^
vte.c: In function '_vte_terminal_adjust_adjustments_full':
vte.c:1865:8: warning: comparing floating point with == or != is unsafe [-Wfloat-equal]
  if (v != 1) {
        ^
vte.c:1876:8: warning: comparing floating point with == or != is unsafe [-Wfloat-equal]
  if (v != terminal->pvt->row_count) {
        ^
vte.c:1888:8: warning: comparing floating point with == or != is unsafe [-Wfloat-equal]
  if (v != terminal->pvt->row_count) {
        ^
vte.c: In function '_vte_terminal_set_background_alpha':
vte.c:2426:19: warning: comparing floating point with == or != is unsafe [-Wfloat-equal]
         if (alpha == pvt->background_alpha)
                   ^
vte.c: In function 'vte_terminal_style_updated':
vte.c:4659:20: warning: comparing floating point with == or != is unsafe [-Wfloat-equal]
         if (aspect != terminal->pvt->cursor_aspect_ratio) {
                    ^
vte.c: In function 'vte_terminal_key_press':
vte.c:4781:24: warning: unused variable 'output' [-Wunused-variable]
  char *normal = NULL, *output;
                        ^
vte.c: In function 'vte_terminal_set_cursor_position':
vte.c:6321:23: error: 'struct _VteScreen' has no member named 'cursor_current'
  terminal->pvt->screen->cursor_current.col = column;
                       ^
vte.c:6322:23: error: 'struct _VteScreen' has no member named 'cursor_current'
  terminal->pvt->screen->cursor_current.row = row;
                       ^
Makefile:1430: recipe for target 'libvte_2_91_la-vte.lo' failed
make[3]: *** [libvte_2_91_la-vte.lo] Error 1
make[3]: Leaving directory '/tmp/nix-build-vte-0.40.0.drv-0/vte-0.40.0/src'
Makefile:1100: recipe for target 'all' failed
make[2]: *** [all] Error 2
make[2]: Leaving directory '/tmp/nix-build-vte-0.40.0.drv-0/vte-0.40.0/src'
Makefile:549: recipe for target 'all-recursive' failed
make[1]: *** [all-recursive] Error 1
make[1]: Leaving directory '/tmp/nix-build-vte-0.40.0.drv-0/vte-0.40.0'
Makefile:457: recipe for target 'all' failed
make: *** [all] Error 2
builder for ‘/nix/store/rjzgvq1fdn16qgiws1pqlvjixgwqamlm-vte-0.40.0.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/v0sns1m4fm1rgrbmgblb1lksvbs3y1fp-termite-9.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/gwqfm3ri413pm9v6ikqlgvlyc07rjxc3-system-path.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/4izkalqf33vknnvfg8kv9l7v2rihsbb5-dbus-conf.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/b36wlb0dz0fi8nyx8y9f81imikcza4yw-unit-polkit.service.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/kf5y9a20axr42wd6i1bhj3swcq6kf6j3-unit-dbus.service.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/33p1zhh4k0x742bplfq8vh166y25nsvn-system-units.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/jxz18wn2h8akzlafm6qb5bhmz
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8141
