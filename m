From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs/Firefox/thunderbird crashes on opening dialogs reproducible with a X Window System error reported by GDK
Date: Wed, 09 Jan 2019 11:38:16 +0000
Message-ID: <53697.c452666844@nixpkgs.nixlore.dev>
In-Reply-To: <53697@nixpkgs.nixlore.dev>
References: <53697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53697#issuecomment-452666844
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also emacs:


$ emacs                                                                                                                                                                               [4/13]

(-emacs-wrapped:3418): Gdk-ERROR **: 11:37:32.159: The program '-emacs-wrapped' received an X Window System error.
This probably reflects a bug in the program.
The error was 'BadMatch (invalid parameter attributes)'.
  (Details: serial 1308 error_code 8 request_code 2 (core protocol) minor_code 0)
  (Note to programmers: normally, X errors are reported asynchronously;
   that is, you will receive the error a while after causing it.
   To debug your program, run it with the GDK_SYNCHRONIZE environment
   variable to change this behavior. You can then get a meaningful
   backtrace from your debugger if you break on the gdk_x_error() function.)
Fatal error 5: Trace/breakpoint trap
Backtrace:
/nix/store/9ld05hdlkzzvcd5b88w96aqpcwq07n5j-emacs-26.1/bin/.emacs-wrapped[0x51272e]
/nix/store/9ld05hdlkzzvcd5b88w96aqpcwq07n5j-emacs-26.1/bin/.emacs-wrapped[0x4f7c80]
/nix/store/9ld05hdlkzzvcd5b88w96aqpcwq07n5j-emacs-26.1/bin/.emacs-wrapped[0x51099e]
/nix/store/9ld05hdlkzzvcd5b88w96aqpcwq07n5j-emacs-26.1/bin/.emacs-wrapped[0x510bc2]
/nix/store/9ld05hdlkzzvcd5b88w96aqpcwq07n5j-emacs-26.1/bin/.emacs-wrapped[0x510cc9]
/nix/store/p8fyjvz3djclmndwxjfcj7zkmx89wniw-glibc-2.27/lib/libpthread.so.0(+0x11ed0)[0x7fb9277e0ed0]
/nix/store/1g6nfn8iqgd871mk3lyriz5nlkk7ilxl-glib-2.58.2/lib/libglib-2.0.so.0(g_log_writer_default+0x1c9)[0x7fb92b86ce39]
/nix/store/1g6nfn8iqgd871mk3lyriz5nlkk7ilxl-glib-2.58.2/lib/libglib-2.0.so.0(g_log_structured_array+0x7e)[0x7fb92b86ad8e]
/nix/store/1g6nfn8iqgd871mk3lyriz5nlkk7ilxl-glib-2.58.2/lib/libglib-2.0.so.0(g_log_structured_standard+0x1a4)[0x7fb92b86b944]
/nix/store/jdf4bpilaxz9s4lpym25wb18bdkfkdpb-gtk+3-3.24.2/lib/libgdk-3.so.0(+0x64221)[0x7fb92cfb8221]
/nix/store/jdf4bpilaxz9s4lpym25wb18bdkfkdpb-gtk+3-3.24.2/lib/libgdk-3.so.0(+0x70ff3)[0x7fb92cfc4ff3]
/nix/store/6llpr7xfqdysz7zncbkj56a96xiw1f0v-libX11-1.6.7/lib/libX11.so.6(_XError+0x11a)[0x7fb92b0e667a]
/nix/store/6llpr7xfqdysz7zncbkj56a96xiw1f0v-libX11-1.6.7/lib/libX11.so.6(+0x4556b)[0x7fb92b0e356b]
/nix/store/6llpr7xfqdysz7zncbkj56a96xiw1f0v-libX11-1.6.7/lib/libX11.so.6(+0x45615)[0x7fb92b0e3615]
/nix/store/6llpr7xfqdysz7zncbkj56a96xiw1f0v-libX11-1.6.7/lib/libX11.so.6(_XReply+0x230)[0x7fb92b0e4590]
/nix/store/6llpr7xfqdysz7zncbkj56a96xiw1f0v-libX11-1.6.7/lib/libX11.so.6(XGetWindowProperty+0x105)[0x7fb92b0ca0d5]
/nix/store/jdf4bpilaxz9s4lpym25wb18bdkfkdpb-gtk+3-3.24.2/lib/libgdk-3.so.0(+0x64c85)[0x7fb92cfb8c85]
/nix/store/jdf4bpilaxz9s4lpym25wb18bdkfkdpb-gtk+3-3.24.2/lib/libgdk-3.so.0(+0x65cb9)[0x7fb92cfb9cb9]
/nix/store/jdf4bpilaxz9s4lpym25wb18bdkfkdpb-gtk+3-3.24.2/lib/libgdk-3.so.0(+0x6be10)[0x7fb92cfbfe10]
/nix/store/jdf4bpilaxz9s4lpym25wb18bdkfkdpb-gtk+3-3.24.2/lib/libgdk-3.so.0(+0x6b929)[0x7fb92cfbf929]
/nix/store/jdf4bpilaxz9s4lpym25wb18bdkfkdpb-gtk+3-3.24.2/lib/libgdk-3.so.0(gdk_display_get_event+0x40)[0x7fb92cf8a120]
/nix/store/jdf4bpilaxz9s4lpym25wb18bdkfkdpb-gtk+3-3.24.2/lib/libgdk-3.so.0(+0x6b582)[0x7fb92cfbf582]
/nix/store/1g6nfn8iqgd871mk3lyriz5nlkk7ilxl-glib-2.58.2/lib/libglib-2.0.so.0(g_main_context_dispatch+0x31f)[0x7fb92b862bcf]
/nix/store/1g6nfn8iqgd871mk3lyriz5nlkk7ilxl-glib-2.58.2/lib/libglib-2.0.so.0(+0x5de80)[0x7fb92b862e80]
/nix/store/1g6nfn8iqgd871mk3lyriz5nlkk7ilxl-glib-2.58.2/lib/libglib-2.0.so.0(g_main_context_iteration+0x2c)[0x7fb92b86305c]
/nix/store/jdf4bpilaxz9s4lpym25wb18bdkfkdpb-gtk+3-3.24.2/lib/libgtk-3.so.0(gtk_main_iteration+0x15)[0x7fb92d488735]
/nix/store/9ld05hdlkzzvcd5b88w96aqpcwq07n5j-emacs-26.1/bin/.emacs-wrapped[0x4c84aa]
/nix/store/9ld05hdlkzzvcd5b88w96aqpcwq07n5j-emacs-26.1/bin/.emacs-wrapped[0x500d81]
/nix/store/9ld05hdlkzzvcd5b88w96aqpcwq07n5j-emacs-26.1/bin/.emacs-wrapped[0x5011a5]
/nix/store/9ld05hdlkzzvcd5b88w96aqpcwq07n5j-emacs-26.1/bin/.emacs-wrapped[0x4d1b79]
/nix/store/9ld05hdlkzzvcd5b88w96aqpcwq07n5j-emacs-26.1/bin/.emacs-wrapped[0x426658]
/nix/store/9ld05hdlkzzvcd5b88w96aqpcwq07n5j-emacs-26.1/bin/.emacs-wrapped[0x56e500]
/nix/store/9ld05hdlkzzvcd5b88w96aqpcwq07n5j-emacs-26.1/bin/.emacs-wrapped[0x5a9860]
/nix/store/9ld05hdlkzzvcd5b88w96aqpcwq07n5j-emacs-26.1/bin/.emacs-wrapped[0x56e47b]
/nix/store/9ld05hdlkzzvcd5b88w96aqpcwq07n5j-emacs-26.1/bin/.emacs-wrapped[0x5a9860]
/nix/store/9ld05hdlkzzvcd5b88w96aqpcwq07n5j-emacs-26.1/bin/.emacs-wrapped[0x56e47b]
/nix/store/9ld05hdlkzzvcd5b88w96aqpcwq07n5j-emacs-26.1/bin/.emacs-wrapped[0x5701e2]
/nix/store/9ld05hdlkzzvcd5b88w96aqpcwq07n5j-emacs-26.1/bin/.emacs-wrapped[0x56e500]
/nix/store/9ld05hdlkzzvcd5b88w96aqpcwq07n5j-emacs-26.1/bin/.emacs-wrapped[0x5a9860]
/nix/store/9ld05hdlkzzvcd5b88w96aqpcwq07n5j-emacs-26.1/bin/.emacs-wrapped[0x56e47b]
/nix/store/9ld05hdlkzzvcd5b88w96aqpcwq07n5j-emacs-26.1/bin/.emacs-wrapped[0x5a9860]
