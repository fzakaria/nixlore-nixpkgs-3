From: "ndom91" <ndom91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] gimp3: init at 3.0.2
Date: Sat, 09 Mar 2024 12:39:37 +0000
Message-ID: <67576.c1986846372@nixpkgs.nixlore.dev>
In-Reply-To: <67576@nixpkgs.nixlore.dev>
References: <67576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67576#issuecomment-1986846372
X-GitHub-Login: ndom91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using the latest commit as of 09.03 (`d7b47ef7a8c35beafd256037df5936c6282d3090`), it built successfully, but then crashed upon launching.

The little GIMP loader popup appears, runs through fully, and then when gimp is supposed to actually appear, it crashes with the following dump:

Full Dump
```
GNU Image Manipulation Program version 2.99.15
git-describe: GIMP_2.99.?-gad7a2e53eb
Build: unknown rev 0 for linux
# C compiler #
gcc-12.3.0
# Libraries #
using babl version 0.1.106 (compiled against version 0.1.106)
using GEGL version 0.4.46 (compiled against version 0.4.46)
using GLib version 2.78.4 (compiled against version 2.78.4)
using GdkPixbuf version 2.42.10 (compiled against version 2.42.10)
using GTK+ version 3.24.41 (compiled against version 3.24.41)
using Pango version 1.51.0 (compiled against version 1.51.0)
using Fontconfig version 2.14.2 (compiled against version 2.14.2)
using Cairo version 1.18.0 (compiled against version 1.18.0)

```
> fatal error: Aborted

Stack trace:
```
/nix/store/h9mccrkcj8b5r8gy42br181045azyxb3-gimp-2_99_14+date=2023-03-17/lib/libgimpbase-3.0.so.0(gimp_stack_trace_print+0x408)[0x7f094b454928]
gimp-2.99[0x4bc655]
gimp-2.99[0x4bca68]
gimp-2.99[0x4bf6d9]
/nix/store/xmprbk52mlcdsljz66m8yf7cf0xf36n1-glibc-2.38-44/lib/libc.so.6(+0x3da70)[0x7f094991fa70]
/nix/store/xmprbk52mlcdsljz66m8yf7cf0xf36n1-glibc-2.38-44/lib/libc.so.6(+0x8cddc)[0x7f094996eddc]
/nix/store/xmprbk52mlcdsljz66m8yf7cf0xf36n1-glibc-2.38-44/lib/libc.so.6(raise+0x16)[0x7f094991f9c6]
/nix/store/xmprbk52mlcdsljz66m8yf7cf0xf36n1-glibc-2.38-44/lib/libc.so.6(abort+0xd7)[0x7f09499088fa]
/nix/store/f3v1vx92y1cvhbhvm2yi28y9pqxfwlwp-glib-2.78.4/lib/libglib-2.0.so.0(+0x22fdb)[0x7f094ab19fdb]
/nix/store/f3v1vx92y1cvhbhvm2yi28y9pqxfwlwp-glib-2.78.4/lib/libglib-2.0.so.0(g_assertion_message_error+0xb1)[0x7f094ab816f1]
/nix/store/isr05s98lahxzss24g219jhvpy4f3qbr-gtk+3-3.24.41/lib/libgtk-3.so.0(+0x1cb198)[0x7f094a1cb198]
/nix/store/isr05s98lahxzss24g219jhvpy4f3qbr-gtk+3-3.24.41/lib/libgtk-3.so.0(+0x1cb99e)[0x7f094a1cb99e]
/nix/store/isr05s98lahxzss24g219jhvpy4f3qbr-gtk+3-3.24.41/lib/libgtk-3.so.0(+0x1dfa8d)[0x7f094a1dfa8d]
/nix/store/isr05s98lahxzss24g219jhvpy4f3qbr-gtk+3-3.24.41/lib/libgtk-3.so.0(+0x12da63)[0x7f094a12da63]
/nix/store/isr05s98lahxzss24g219jhvpy4f3qbr-gtk+3-3.24.41/lib/libgtk-3.so.0(+0x132df8)[0x7f094a132df8]
/nix/store/isr05s98lahxzss24g219jhvpy4f3qbr-gtk+3-3.24.41/lib/libgtk-3.so.0(+0x1e0213)[0x7f094a1e0213]
/nix/store/isr05s98lahxzss24g219jhvpy4f3qbr-gtk+3-3.24.41/lib/libgtk-3.so.0(+0x2a39f5)[0x7f094a2a39f5]
/nix/store/isr05s98lahxzss24g219jhvpy4f3qbr-gtk+3-3.24.41/lib/libgtk-3.so.0(gtk_widget_get_preferred_width+0x7e)[0x7f094a2a43ae]
/nix/store/isr05s98lahxzss24g219jhvpy4f3qbr-gtk+3-3.24.41/lib/libgtk-3.so.0(+0xd9c7f)[0x7f094a0d9c7f]
/nix/store/isr05s98lahxzss24g219jhvpy4f3qbr-gtk+3-3.24.41/lib/libgtk-3.so.0(+0x12da63)[0x7f094a12da63]
/nix/store/isr05s98lahxzss24g219jhvpy4f3qbr-gtk+3-3.24.41/lib/libgtk-3.so.0(+0x132df8)[0x7f094a132df8]
/nix/store/isr05s98lahxzss24g219jhvpy4f3qbr-gtk+3-3.24.41/lib/libgtk-3.so.0(+0xd9123)[0x7f094a0d9123]
/nix/store/isr05s98lahxzss24g219jhvpy4f3qbr-gtk+3-3.24.41/lib/libgtk-3.so.0(+0x2a39f5)[0x7f094a2a39f5]
/nix/store/isr05s98lahxzss24g219jhvpy4f3qbr-gtk+3-3.24.41/lib/libgtk-3.so.0(gtk_widget_get_preferred_width+0x7e)[0x7f094a2a43ae]
/nix/store/isr05s98lahxzss24g219jhvpy4f3qbr-gtk+3-3.24.41/lib/libgtk-3.so.0(+0x2a39f5)[0x7f094a2a39f5]
/nix/store/isr05s98lahxzss24g219jhvpy4f3qbr-gtk+3-3.24.41/lib/libgtk-3.so.0(gtk_widget_get_preferred_width+0x7e)[0x7f094a2a43ae]
/nix/store/isr05s98lahxzss24g219jhvpy4f3qbr-gtk+3-3.24.41/lib/libgtk-3.so.0(+0xd43a1)[0x7f094a0d43a1]
/nix/store/isr05s98lahxzss24g219jhvpy4f3qbr-gtk+3-3.24.41/lib/libgtk-3.so.0(+0x27f806)[0x7f094a27f806]
/nix/store/isr05s98lahxzss24g219jhvpy4f3qbr-gtk+3-3.24.41/lib/libgtk-3.so.0(+0x2a39f5)[0x7f094a2a39f5]
/nix/store/isr05s98lahxzss24g219jhvpy4f3qbr-gtk+3-3.24.41/lib/libgtk-3.so.0(gtk_widget_get_preferred_width+0x7e)[0x7f094a2a43ae]
/nix/store/isr05s98lahxzss24g219jhvpy4f3qbr-gtk+3-3.24.41/lib/libgtk-3.so.0(+0x12da63)[0x7f094a12da63]
/nix/store/isr05s98lahxzss24g219jhvpy4f3qbr-gtk+3-3.24.41/lib/libgtk-3.so.0(+0x132df8)[0x7f094a132df8]
/nix/store/isr05s98lahxzss24g219jhvpy4f3qbr-gtk+3-3.24.41/lib/libgtk-3.so.0(+0x1fa6e7)[0x7f094a1fa6e7]
/nix/store/isr05s98lahxzss24g219jhvpy4f3qbr-gtk+3-3.24.41/lib/libgtk-3.so.0(+0x2a39f5)[0x7f094a2a39f5]
/nix/store/isr05s98lahxzss24g219jhvpy4f3qbr-gtk+3-3.24.41/lib/libgtk-3.so.0(gtk_widget_get_preferred_width+0x7e)[0x7f094a2a43ae]
/nix/store/isr05s98lahxzss24g219jhvpy4f3qbr-gtk+3-3.24.41/lib/libgtk-3.so.0(+0x1fa3fa)[0x7f094a1fa3fa]
/nix/store/isr05s98lahxzss24g219jhvpy4f3qbr-gtk+3-3.24.41/lib/libgtk-3.so.0(+0x12da63)[0x7f094a12da63]
/nix/store/isr05s98lahxzss24g219jhvpy4f3qbr-gtk+3-3.24.41/lib/libgtk-3.so.0(+0x132df8)[0x7f094a132df8]
/nix/store/isr05s98lahxzss24g219jhvpy4f3qbr-gtk+3-3.24.41/lib/libgtk-3.so.0(+0x1fa580)[0x7f094a1fa580]
/nix/store/isr05s98lahxzss24g219jhvpy4f3qbr-gtk+3-3.24.41/lib/libgtk-3.so.0(+0x12da63)[0x7f094a12da63]
/nix/store/isr05s98lahxzss24g219jhvpy4f3qbr-gtk+3-3.24.41/lib/libgtk-3.so.0(+0x132df8)[0x7f094a132df8]
/nix/store/isr05s98lahxzss24g219jhvpy4f3qbr-gtk+3-3.24.41/lib/libgtk-3.so.0(+0x1fa68a)[0x7f094a1fa68a]
/nix/store/isr05s98lahxzss24g219jhvpy4f3qbr-gtk+3-3.24.41/lib/libgtk-3.so.0(+0x2a3de6)[0x7f094a2a3de6]
/nix/store/isr05s98lahxzss24g219jhvpy4f3qbr-gtk+3-3.24.41/lib/libgtk-3.so.0(gtk_widget_get_preferred_height+0x81)[0x7f094a2a3731]
/nix/store/isr05s98lahxzss24g219jhvpy4f3qbr-gtk+3-3.24.41/lib/libgtk-3.so.0(+0x34d707)[0x7f094a34d707]
/nix/store/isr05s98lahxzss24g219jhvpy4f3qbr-gtk+3-3.24.41/lib/libgtk-3.so.0(+0x34dc2f)[0x7f094a34dc2f]
/nix/store/f3v1vx92y1cvhbhvm2yi28y9pqxfwlwp-glib-2.78.4/lib/libgobject-2.0.so.0(+0x1c8ad)[0x7f094ac5c8ad]
/nix/store/f3v1vx92y1cvhbhvm2yi28y9pqxfwlwp-glib-2.78.4/lib/libgobject-2.0.so.0(g_object_set_valist+0x28c)[0x7f094ac5f9dc]
/nix/store/f3v1vx92y1cvhbhvm2yi28y9pqxfwlwp-glib-2.78.4/lib/libgobject-2.0.so.0(g_object_set+0xec)[0x7f094ac6054c]
/nix/store/isr05s98lahxzss24g219jhvpy4f3qbr-gtk+3-3.24.41/lib/libgtk-3.so.0(gtk_scrolled_window_set_hadjustment+0x163)[0x7f094a28d9b3]
/nix/store/f3v1vx92y1cvhbhvm2yi28y9pqxfwlwp-glib-2.78.4/lib/libgobject-2.0.so.0(+0x1c986)[0x7f094ac5c986]
/nix/store/f3v1vx92y1cvhbhvm2yi28y9pqxfwlwp-glib-2.78.4/lib/libgobject-2.0.so.0(+0x1d188)[0x7f094ac5d188]
/nix/store/f3v1vx92y1cvhbhvm2yi28y9pqxfwlwp-glib-2.78.4/lib/libgobject-2.0.so.0(g_object_newv+0x32c)[0x7f094ac5ebac]
/nix/store/isr05s98lahxzss24g219jhvpy4f3qbr-gtk+3-3.24.41/lib/libgtk-3.so.0(+0xe16e4)[0x7f094a0e16e4]
/nix/store/isr05s98lahxzss24g219jhvpy4f3qbr-gtk+3-3.24.41/lib/libgtk-3.so.0(+0xe2cf5)[0x7f094a0e2cf5]
/nix/store/isr05s98lahxzss24g219jhvpy4f3qbr-gtk+3-3.24.41/lib/libgtk-3.so.0(+0xe3c00)[0x7f094a0e3c00]
/nix/store/f3v1vx92y1cvhbhvm2yi28y9pqxfwlwp-glib-2.78.4/lib/libglib-2.0.so.0(+0x619a0)[0x7f094ab589a0]
/nix/store/f3v1vx92y1cvhbhvm2yi28y9pqxfwlwp-glib-2.78.4/lib/libglib-2.0.so.0(g_markup_parse_context_parse+0x12d5)[0x7f094ab59ed5]
/nix/store/isr05s98lahxzss24g219jhvpy4f3qbr-gtk+3-3.24.41/lib/libgtk-3.so.0(+0xe4c43)[0x7f094a0e4c43]
/nix/store/isr05s98lahxzss24g219jhvpy4f3qbr-gtk+3-3.24.41/lib/libgtk-3.so.0(gtk_builder_extend_with_template+0x194)[0x7f094a0df784]
/nix/store/isr05s98lahxzss24g219jhvpy4f3qbr-gtk+3-3.24.41/lib/libgtk-3.so.0(gtk_widget_init_template+0xde)[0x7f094a364abe]
/nix/store/isr05s98lahxzss24g219jhvpy4f3qbr-gtk+3-3.24.41/lib/libgtk-3.so.0(+0x196a60)[0x7f094a196a60]
/nix/store/f3v1vx92y1cvhbhvm2yi28y9pqxfwlwp-glib-2.78.4/lib/libgobject-2.0.so.0(g_type_create_instance+0x211)[0x7f094ac79991]
/nix/store/f3v1vx92y1cvhbhvm2yi28y9pqxfwlwp-glib-2.78.4/lib/libgobject-2.0.so.0(+0x1d0d0)[0x7f094ac5d0d0]
/nix/store/f3v1vx92y1cvhbhvm2yi28y9pqxfwlwp-glib-2.78.4/lib/libgobject-2.0.so.0(g_object_newv+0x32c)[0x7f094ac5ebac]
/nix/store/isr05s98lahxzss24g219jhvpy4f3qbr-gtk+3-3.24.41/lib/libgtk-3.so.0(+0xe16e4)[0x7f094a0e16e4]
/nix/store/isr05s98lahxzss24g219jhvpy4f3qbr-gtk+3-3.24.41/lib/libgtk-3.so.0(+0xe2cf5)[0x7f094a0e2cf5]
/nix/store/isr05s98lahxzss24g219jhvpy4f3qbr-gtk+3-3.24.41/lib/libgtk-3.so.0(+0xe3c00)[0x7f094a0e3c00]
/nix/store/f3v1vx92y1cvhbhvm2yi28y9pqxfwlwp-glib-2.78.4/lib/libglib-2.0.so.0(+0x619a0)[0x7f094ab589a0]
/nix/store/f3v1vx92y1cvhbhvm2yi28y9pqxfwlwp-glib-2.78.4/lib/libglib-2.0.so.0(g_markup_parse_context_parse+0x12d5)[0x7f094ab59ed5]
/nix/store/isr05s98lahxzss24g219jhvpy4f3qbr-gtk+3-3.24.41/lib/libgtk-3.so.0(+0xe4c43)[0x7f094a0e4c43]
/nix/store/isr05s98lahxzss24g219jhvpy4f3qbr-gtk+3-3.24.41/lib/libgtk-3.so.0(gtk_builder_extend_with_template+0x194)[0x7f094a0df784]
/nix/store/isr05s98lahxzss24g219jhvpy4f3qbr-gtk+3-3.24.41/lib/libgtk-3.so.0(gtk_widget_init_template+0xde)[0x7f094a364abe]
/nix/store/isr05s98lahxzss24g219jhvpy4f3qbr-gtk+3-3.24.41/lib/libgtk-3.so.0(+0x18e6ce)[0x7f094a18e6ce]
/nix/store/f3v1vx92y1cvhbhvm2yi28y9pqxfwlwp-glib-2.78.4/lib/libgobject-2.0.so.0(g_type_create_instance+0x1d3)[0x7f094ac79953]
/nix/store/f3v1vx92y1cvhbhvm2yi28y9pqxfwlwp-glib-2.78.4/lib/libgobject-2.0.so.0(+0x1d0d0)[0x7f094ac5d0d0]
/nix/store/f3v1vx92y1cvhbhvm2yi28y9pqxfwlwp-glib-2.78.4/lib/libgobject-2.0.so.0(g_object_new_valist+0x1b3)[0x7f094ac5edb3]
/nix/store/f3v1vx92y1cvhbhvm2yi28y9pqxfwlwp-glib-2.78.4/lib/libgobject-2.0.so.0(g_object_new+0x99)[0x7f094ac5f409]
/nix/store/h9mccrkcj8b5r8gy42br181045azyxb3-gimp-2_99_14+date=2023-03-17/lib/libgimpwidgets-3.0.so.0(gimp_color_profile_chooser_dialog_new+0x2d6)[0x7f094b02d8c6]
gimp-2.99[0x832dea]
/nix/store/f3v1vx92y1cvhbhvm2yi28y9pqxfwlwp-glib-2.78.4/lib/libgobject-2.0.so.0(g_type_create_instance+0x211)[0x7f094ac79991]
/nix/store/f3v1vx92y1cvhbhvm2yi28y9pqxfwlwp-glib-2.78.4/lib/libgobject-2.0.so.0(+0x1d0d0)[0x7f094ac5d0d0]
/nix/store/f3v1vx92y1cvhbhvm2yi28y9pqxfwlwp-glib-2.78.4/lib/libgobject-2.0.so.0(g_object_new_with_properties+0x2fc)[0x7f094ac5e82c]
/nix/store/f3v1vx92y1cvhbhvm2yi28y9pqxfwlwp-glib-2.78.4/lib/libgobject-2.0.so.0(g_object_new+0xc1)[0x7f094ac5f431]
gimp-2.99[0x828ee4]
/nix/store/f3v1vx92y1cvhbhvm2yi28y9pqxfwlwp-glib-2.78.4/lib/libgobject-2.0.so.0(+0x1d1a6)[0x7f094ac5d1a6]
/nix/store/f3v1vx92y1cvhbhvm2yi28y9pqxfwlwp-glib-2.78.4/lib/libgobject-2.0.so.0(g_object_new_valist+0x1b3)[0x7f094ac5edb3]
/nix/store/f3v1vx92y1cvhbhvm2yi28y9pqxfwlwp-glib-2.78.4/lib/libgobject-2.0.so.0(g_object_new+0x99)[0x7f094ac5f409]
gimp-2.99(gimp_display_shell_new+0x10f)[0x82685f]
gimp-2.99(gimp_display_new+0x197)[0x813047]
gimp-2.99[0x4d4f4c]
gimp-2.99[0x4ce7e3]
/nix/store/f3v1vx92y1cvhbhvm2yi28y9pqxfwlwp-glib-2.78.4/lib/libgobject-2.0.so.0(g_closure_invoke+0x160)[0x7f094ac574f0]
/nix/store/f3v1vx92y1cvhbhvm2yi28y9pqxfwlwp-glib-2.78.4/lib/libgobject-2.0.so.0(+0x2a84f)[0x7f094ac6a84f]
/nix/store/f3v1vx92y1cvhbhvm2yi28y9pqxfwlwp-glib-2.78.4/lib/libgobject-2.0.so.0(+0x2bb8c)[0x7f094ac6bb8c]
/nix/store/f3v1vx92y1cvhbhvm2yi28y9pqxfwlwp-glib-2.78.4/lib/libgobject-2.0.so.0(g_signal_emit_valist+0x32)[0x7f094ac71832]
/nix/store/f3v1vx92y1cvhbhvm2yi28y9pqxfwlwp-glib-2.78.4/lib/libgobject-2.0.so.0(g_signal_emit+0x8f)[0x7f094ac718df]
gimp-2.99(gimp_restore+0xfd)[0x5f476d]
gimp-2.99[0x4bb9b9]
/nix/store/f3v1vx92y1cvhbhvm2yi28y9pqxfwlwp-glib-2.78.4/lib/libgobject-2.0.so.0(g_closure_invoke+0x160)[0x7f094ac574f0]

```
