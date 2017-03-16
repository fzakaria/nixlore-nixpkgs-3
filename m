From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gtk3: segfault on Darwin
Date: Thu, 16 Mar 2017 03:38:08 +0000
Message-ID: <23946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23946
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

All programs that link to `gtk+3` segfault when executed. This doesn't happen when the executable is linked to other non-nixpkgs versions of the `gtk+3` library.

### Steps to reproduce
```c
// example.c
#include <gtk/gtk.h>

static void activate (GtkApplication* app, gpointer user_data) {
    GtkWidget *window;

    window = gtk_application_window_new (app);
    gtk_window_set_title (GTK_WINDOW (window), "Window");
    gtk_window_set_default_size (GTK_WINDOW (window), 200, 200);
    gtk_widget_show_all (window);
}

int main (int argc, char **argv) {
    GtkApplication *app;
    int status;

    app = gtk_application_new ("org.gtk.example", G_APPLICATION_FLAGS_NONE);
    g_signal_connect (app, "activate", G_CALLBACK (activate), NULL);
    status = g_application_run (G_APPLICATION (app), argc, argv);
    g_object_unref (app);

    return status;
}
```
```make
# Makefile
example: example.c
	clang `pkg-config --cflags gtk+-3.0` -o $@ $< `pkg-config --libs gtk+-3.0`

install: example
	mkdir -p $(out)
	cp example $(out)
```
```nix
{ nixpkgs ? import <nixpkgs> {} }:
let
  inherit (nixpkgs.pkgs) gtk3;
  inherit (nixpkgs.pkgs) pkgconfig;
  inherit (nixpkgs) stdenv;
in
stdenv.mkDerivation {
  name = "gtk-test";
  src = ./.;

  buildInputs = [ gtk3 pkgconfig ];
}
```
Building it with just `make` using `pkg-config` and `gtk+3` from Homebrew, the compiled executable runs and produces a blank window. Building with `nix-build` and running the compiled executable produces a segfault with the following backtrace.
```
* thread #1: tid = 0x10f3035, 0x00007fff8fe39dd6 libsystem_kernel.dylib`__pthread_kill + 10, queue = 'com.apple.main-thread', stop reason = signal SIGABRT
  * frame #0: 0x00007fff8fe39dd6 libsystem_kernel.dylib`__pthread_kill + 10
    frame #1: 0x00007fff8ff25787 libsystem_pthread.dylib`pthread_kill + 90
    frame #2: 0x00007fff8fd9f420 libsystem_c.dylib`abort + 129
    frame #3: 0x00007fff8fe99f21 libsystem_malloc.dylib`szone_error + 626
    frame #4: 0x000000010121b162 CoreFoundation`__CFBasicHashRehash + 3154
    frame #5: 0x000000010121d7f5 CoreFoundation`__CFBasicHashAddValue + 85
    frame #6: 0x000000010121b31b CoreFoundation`CFBasicHashAddValue + 315
    frame #7: 0x000000010124d7bd CoreFoundation`CFRunLoopAddObserver + 381
    frame #8: 0x00000001006f4fae libgdk-3.0.dylib`_gdk_quartz_event_loop_init + 206
    frame #9: 0x00000001006f2059 libgdk-3.0.dylib`_gdk_quartz_events_init + 9
    frame #10: 0x00000001006f1753 libgdk-3.0.dylib`_gdk_quartz_display_open + 163
    frame #11: 0x00000001006d2167 libgdk-3.0.dylib`gdk_display_manager_open_display + 343
    frame #12: 0x000000010021f7d3 libgtk-3.0.dylib`gtk_init_check + 19
    frame #13: 0x000000010021f84d libgtk-3.0.dylib`gtk_init + 13
    frame #14: 0x000000010010fa80 libgtk-3.0.dylib`gtk_application_startup + 80
    frame #15: 0x0000000100a944c0 libgobject-2.0.0.dylib`g_closure_invoke + 272
    frame #16: 0x0000000100aa965d libgobject-2.0.0.dylib`signal_emit_unlocked_R + 1245
    frame #17: 0x0000000100aaa71d libgobject-2.0.0.dylib`g_signal_emit_valist + 2205
    frame #18: 0x0000000100aaada6 libgobject-2.0.0.dylib`g_signal_emit + 134
    frame #19: 0x000000010097a657 libgio-2.0.0.dylib`g_application_register + 215
    frame #20: 0x000000010097c362 libgio-2.0.0.dylib`g_application_real_local_command_line + 1170
    frame #21: 0x000000010097ac11 libgio-2.0.0.dylib`g_application_run + 337
    frame #22: 0x0000000100000e4d example`main + 93
    frame #23: 0x00007fff8fd0b255 libdyld.dylib`start + 1
    frame #24: 0x00007fff8fd0b255 libdyld.dylib`start + 1
```
## Technical details

* System: OSX Sierra (10.12.3 (16D32))
* Nix version: 1.116
* Nixpkgs version: 17.09pre102933.26625c9

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23946
