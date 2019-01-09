From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Emacs/Firefox/thunderbird crashes on opening dialogs reproducible with a X Window System error reported by GDK
Date: Wed, 09 Jan 2019 11:23:03 +0000
Message-ID: <53697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53697
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Firefox crashes right when I try to enter a url. Both firefox and firefox-bin are affected. Thunderbird crashes when I click on a button in the context menu (i.e. right-click on a url).


I am on commit 6e3eee833d7df11a82a6119760a7b1379a0c3ffe

The error is similar in both cases:

```
$ thunderbird
[calBackendLoader] Using Thunderbird's builtin libical backend
JavaScript error: chrome://global/content/bindings/tree.xml, line 1285: TypeError: this.parentNode is null
JavaScript error: chrome://messenger/content/mailWidgets.xml, line 2728: TypeError: this._parentMenupopup is null

(thunderbird:31728): Gdk-ERROR **: 11:11:32.999: The program 'thunderbird' received an X Window System error.
This probably reflects a bug in the program.
The error was 'BadMatch (invalid parameter attributes)'.
  (Details: serial 2705 error_code 8 request_code 2 (core protocol) minor_code 0)
  (Note to programmers: normally, X errors are reported asynchronously;
   that is, you will receive the error a while after causing it.
   To debug your program, run it with the GDK_SYNCHRONIZE environment
   variable to change this behavior. You can then get a meaningful
   backtrace from your debugger if you break on the gdk_x_error() function.)
[1]    31728 trace trap (core dumped)  thunderbird
thunderbird  12.85s user 1.43s system 93% cpu 15.272 total
```

```
(gdb) bt
#0  0x00007fc3efa5de39 in g_log_writer_default () from /nix/store/1g6nfn8iqgd871mk3lyriz5nlkk7ilxl-glib-2.58.2/lib/libglib-2.0.so.0
#1  0x00007fc3efa5bd8e in g_log_structured_array () from /nix/store/1g6nfn8iqgd871mk3lyriz5nlkk7ilxl-glib-2.58.2/lib/libglib-2.0.so.0
#2  0x00007fc3efa5c944 in g_log_structured_standard () from /nix/store/1g6nfn8iqgd871mk3lyriz5nlkk7ilxl-glib-2.58.2/lib/libglib-2.0.so.0
#3  0x00007fc3f5af1221 in _gdk_x11_display_error_event () from /nix/store/jdf4bpilaxz9s4lpym25wb18bdkfkdpb-gtk+3-3.24.2/lib/libgdk-3.so.0
#4  0x00007fc3f5afdff3 in gdk_x_error () from /nix/store/jdf4bpilaxz9s4lpym25wb18bdkfkdpb-gtk+3-3.24.2/lib/libgdk-3.so.0
#5  0x00007fc3f2e5d67a in _XError () from /nix/store/6llpr7xfqdysz7zncbkj56a96xiw1f0v-libX11-1.6.7/lib/libX11.so.6
#6  0x00007fc3f2e5a56b in handle_error () from /nix/store/6llpr7xfqdysz7zncbkj56a96xiw1f0v-libX11-1.6.7/lib/libX11.so.6
#7  0x00007fc3f2e5a615 in handle_response () from /nix/store/6llpr7xfqdysz7zncbkj56a96xiw1f0v-libX11-1.6.7/lib/libX11.so.6
#8  0x00007fc3f2e5af75 in _XEventsQueued () from /nix/store/6llpr7xfqdysz7zncbkj56a96xiw1f0v-libX11-1.6.7/lib/libX11.so.6
#9  0x00007fc3f2e4ca7d in XPending () from /nix/store/6llpr7xfqdysz7zncbkj56a96xiw1f0v-libX11-1.6.7/lib/libX11.so.6
#10 0x00007fc3f5af869e in gdk_event_source_prepare () from /nix/store/jdf4bpilaxz9s4lpym25wb18bdkfkdpb-gtk+3-3.24.2/lib/libgdk-3.so.0
#11 0x00007fc3efa53171 in g_main_context_prepare () from /nix/store/1g6nfn8iqgd871mk3lyriz5nlkk7ilxl-glib-2.58.2/lib/libglib-2.0.so.0
#12 0x00007fc3efa53cbb in g_main_context_iterate.isra () from /nix/store/1g6nfn8iqgd871mk3lyriz5nlkk7ilxl-glib-2.58.2/lib/libglib-2.0.so.0
#13 0x00007fc3efa5405c in g_main_context_iteration () from /nix/store/1g6nfn8iqgd871mk3lyriz5nlkk7ilxl-glib-2.58.2/lib/libglib-2.0.so.0
#14 0x00007fc3e995585f in ?? () from /nix/store/y56gf9p6lqay6yhn8vs1vd09dswm1b2w-thunderbird-60.4.0/lib/thunderbird/libxul.so
#15 0x00007fc3e991dd22 in ?? () from /nix/store/y56gf9p6lqay6yhn8vs1vd09dswm1b2w-thunderbird-60.4.0/lib/thunderbird/libxul.so
#16 0x00007fc3e991df1c in ?? () from /nix/store/y56gf9p6lqay6yhn8vs1vd09dswm1b2w-thunderbird-60.4.0/lib/thunderbird/libxul.so
#17 0x00007fc3e7b058c7 in ?? () from /nix/store/y56gf9p6lqay6yhn8vs1vd09dswm1b2w-thunderbird-60.4.0/lib/thunderbird/libxul.so
#18 0x00007fc3e7b0ecc8 in ?? () from /nix/store/y56gf9p6lqay6yhn8vs1vd09dswm1b2w-thunderbird-60.4.0/lib/thunderbird/libxul.so
#19 0x00007fc3e7e1fe7a in ?? () from /nix/store/y56gf9p6lqay6yhn8vs1vd09dswm1b2w-thunderbird-60.4.0/lib/thunderbird/libxul.so
#20 0x00007fc3e7dfccb0 in ?? () from /nix/store/y56gf9p6lqay6yhn8vs1vd09dswm1b2w-thunderbird-60.4.0/lib/thunderbird/libxul.so
#21 0x00007fc3e991aa28 in ?? () from /nix/store/y56gf9p6lqay6yhn8vs1vd09dswm1b2w-thunderbird-60.4.0/lib/thunderbird/libxul.so
#22 0x00007fc3ea806c0e in ?? () from /nix/store/y56gf9p6lqay6yhn8vs1vd09dswm1b2w-thunderbird-60.4.0/lib/thunderbird/libxul.so
#23 0x00007fc3ea8a05ed in ?? () from /nix/store/y56gf9p6lqay6yhn8vs1vd09dswm1b2w-thunderbird-60.4.0/lib/thunderbird/libxul.so
#24 0x00007fc3ea8a1842 in ?? () from /nix/store/y56gf9p6lqay6yhn8vs1vd09dswm1b2w-thunderbird-60.4.0/lib/thunderbird/libxul.so
#25 0x00007fc3ea8a1b02 in ?? () from /nix/store/y56gf9p6lqay6yhn8vs1vd09dswm1b2w-thunderbird-60.4.0/lib/thunderbird/libxul.so
#26 0x000000000040628c in ?? ()
#27 0x0000000000405a29 in ?? ()
#28 0x00007fc3f7ef5b5e in __libc_start_main () from /nix/store/p8fyjvz3djclmndwxjfcj7zkmx89wniw-glibc-2.27/lib/libc.so.6
#29 0x0000000000405d3a in _start ()
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53697
