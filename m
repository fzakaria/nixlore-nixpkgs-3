From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't open links from Dino in Chromium
Date: Mon, 16 Mar 2020 11:12:01 +0000
Message-ID: <82722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82722
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When i click on a http(s) link in Dino, the cursor shows that something is happening, but then nothing happens. stack trace is visible in journal
```
Mar 16 12:02:49 ethmoid io.elementary.cerbere.desktop[1529]: Fontconfig warning: "/etc/fonts/fonts.conf", line 86: unknown element "blank"
Mar 16 12:02:49 ethmoid io.elementary.cerbere.desktop[1529]: /nix/store/wx1vk75bpdr65g6xwxbj4rw0pk04v5j3-glibc-2.27/lib/libm.so.6: version `GLIBC_2.29' not found (required by /nix/store/d9pbazhmjia1j2kiw2wqirqk38yhpj9a-spidermonkey-60.9.0/lib/libmozjs-60.so)
Mar 16 12:02:49 ethmoid io.elementary.cerbere.desktop[1529]: Failed to load module: /nix/store/2y5d7j56z91z012aiycy9hk8gwh7jzry-glib-networking-2.62.3/lib/gio/modules/libgiolibproxy.so
Mar 16 12:02:49 ethmoid chromium[3447]: Could not load a pixbuf from icon theme.
                                        This may indicate that pixbuf loaders or the mime database could not be found.
Mar 16 12:02:49 ethmoid io.elementary.cerbere.desktop[1529]: **
Mar 16 12:02:49 ethmoid io.elementary.cerbere.desktop[1529]: Gtk:ERROR:../gtk/gtkiconhelper.c:494:ensure_surface_for_gicon: assertion failed (error == NULL): Failed to load /run/current-system/sw/share/icons/elementary/status/16/image-missing.svg: Unable to load image-loading module: /nix/store/giq6qdg140n314jqafk86s7ymgcaj27m-librsvg-2.46.4/lib/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-svg.so: /nix/store/wx1vk75bpdr65g6xwxbj4rw0pk04v5j3-glibc-2.27/lib/libm.so.6: version `GLIBC_2.29' not found (required by /nix/store/giq6qdg140n314jqafk86s7ymgcaj27m-librsvg-2.46.4/lib/librsvg-2.so.2) (gdk-pixbuf-error-quark, 5)
Mar 16 12:02:49 ethmoid io.elementary.cerbere.desktop[1529]: Received signal 6
Mar 16 12:02:49 ethmoid io.elementary.cerbere.desktop[1529]: #0 0x5635284be159 base::debug::CollectStackTrace()
Mar 16 12:02:49 ethmoid io.elementary.cerbere.desktop[1529]: #1 0x56352842a643 base::debug::StackTrace::StackTrace()
Mar 16 12:02:49 ethmoid io.elementary.cerbere.desktop[1529]: #2 0x5635284bdcf1 base::debug::(anonymous namespace)::StackDumpSignalHandler()
Mar 16 12:02:49 ethmoid io.elementary.cerbere.desktop[1529]: #3 0x7f6bf6c06860 <unknown>
Mar 16 12:02:49 ethmoid io.elementary.cerbere.desktop[1529]: #4 0x7f6bf510bbe0 __GI_raise
Mar 16 12:02:49 ethmoid io.elementary.cerbere.desktop[1529]: #5 0x7f6bf510cdc1 __GI_abort
Mar 16 12:02:49 ethmoid io.elementary.cerbere.desktop[1529]: #6 0x7f6bf68b7dc3 g_assertion_message.cold.16
Mar 16 12:02:49 ethmoid io.elementary.cerbere.desktop[1529]: #7 0x7f6bf69130ce g_assertion_message_error
Mar 16 12:02:49 ethmoid io.elementary.cerbere.desktop[1529]: #8 0x7f6bf596cc25 ensure_surface_for_gicon
Mar 16 12:02:49 ethmoid io.elementary.cerbere.desktop[1529]: #9 0x7f6bf596d2d7 gtk_icon_helper_load_surface
Mar 16 12:02:49 ethmoid io.elementary.cerbere.desktop[1529]: #10 0x7f6bf596d3f4 gtk_icon_helper_ensure_surface.part.4
Mar 16 12:02:49 ethmoid io.elementary.cerbere.desktop[1529]: #11 0x7f6bf596d5d8 _gtk_icon_helper_get_size
Mar 16 12:02:49 ethmoid io.elementary.cerbere.desktop[1529]: #12 0x7f6bf5980c6d gtk_image_get_content_size
Mar 16 12:02:49 ethmoid io.elementary.cerbere.desktop[1529]: #13 0x7f6bf58e05b3 gtk_css_custom_gadget_get_preferred_size
Mar 16 12:02:49 ethmoid io.elementary.cerbere.desktop[1529]: #14 0x7f6bf58e4731 gtk_css_gadget_get_preferred_size
Mar 16 12:02:49 ethmoid io.elementary.cerbere.desktop[1529]: #15 0x7f6bf59813d3 gtk_image_get_preferred_height_and_baseline_for_width
Mar 16 12:02:49 ethmoid io.elementary.cerbere.desktop[1529]: #16 0x7f6bf5a3eca1 gtk_widget_query_size_for_orientation
Mar 16 12:02:49 ethmoid io.elementary.cerbere.desktop[1529]: #17 0x7f6bf5a3eec0 gtk_widget_compute_size_for_orientation
Mar 16 12:02:49 ethmoid io.elementary.cerbere.desktop[1529]: #18 0x7f6bf5a3f1f5 gtk_widget_get_preferred_height_and_baseline_for_width
Mar 16 12:02:49 ethmoid io.elementary.cerbere.desktop[1529]: #19 0x7f6bf58e05b3 gtk_css_custom_gadget_get_preferred_size
Mar 16 12:02:49 ethmoid io.elementary.cerbere.desktop[1529]: #20 0x7f6bf58e4731 gtk_css_gadget_get_preferred_size
Mar 16 12:02:49 ethmoid io.elementary.cerbere.desktop[1529]: #21 0x7f6bf589cb43 gtk_button_get_preferred_height_and_baseline_for_width
Mar 16 12:02:49 ethmoid io.elementary.cerbere.desktop[1529]: #22 0x7f6bf5a3eca1 gtk_widget_query_size_for_orientation
Mar 16 12:02:49 ethmoid io.elementary.cerbere.desktop[1529]: #23 0x7f6bf5a3eec0 gtk_widget_compute_size_for_orientation
Mar 16 12:02:49 ethmoid io.elementary.cerbere.desktop[1529]: #24 0x7f6bf5a3f1f5 gtk_widget_get_preferred_height_and_baseline_for_width
Mar 16 12:02:49 ethmoid io.elementary.cerbere.desktop[1529]: #25 0x7f6bf588f5c4 gtk_box_get_content_size
Mar 16 12:02:49 ethmoid io.elementary.cerbere.desktop[1529]: #26 0x7f6bf58e05b3 gtk_css_custom_gadget_get_preferred_size
Mar 16 12:02:49 ethmoid io.elementary.cerbere.desktop[1529]: #27 0x7f6bf58e4731 gtk_css_gadget_get_preferred_size
Mar 16 12:02:49 ethmoid io.elementary.cerbere.desktop[1529]: #28 0x7f6bf588ff63 gtk_box_get_preferred_height_and_baseline_for_width
Mar 16 12:02:49 ethmoid io.elementary.cerbere.desktop[1529]: #29 0x7f6bf5a3eca1 gtk_widget_query_size_for_orientation
Mar 16 12:02:49 ethmoid io.elementary.cerbere.desktop[1529]: #30 0x7f6bf5a3eec0 gtk_widget_compute_size_for_orientation
Mar 16 12:02:49 ethmoid io.elementary.cerbere.desktop[1529]: #31 0x7f6bf5a3e3c1 gtk_widget_get_preferred_height
Mar 16 12:02:49 ethmoid io.elementary.cerbere.desktop[1529]: #32 0x7f6bf5968614 add_child_size
Mar 16 12:02:49 ethmoid io.elementary.cerbere.desktop[1529]: #33 0x7f6bf5968926 gtk_header_bar_get_content_size
Mar 16 12:02:49 ethmoid io.elementary.cerbere.desktop[1529]: #34 0x7f6bf58e05b3 gtk_css_custom_gadget_get_preferred_size
Mar 16 12:02:49 ethmoid io.elementary.cerbere.desktop[1529]: #35 0x7f6bf58e4731 gtk_css_gadget_get_preferred_size
Mar 16 12:02:49 ethmoid io.elementary.cerbere.desktop[1529]: #36 0x7f6bf59683ed gtk_header_bar_get_preferred_height
Mar 16 12:02:49 ethmoid io.elementary.cerbere.desktop[1529]: #37 0x7f6bf5a3e75b gtk_widget_query_size_for_orientation
Mar 16 12:02:49 ethmoid io.elementary.cerbere.desktop[1529]: #38 0x7f6bf5a3eec0 gtk_widget_compute_size_for_orientation
Mar 16 12:02:49 ethmoid io.elementary.cerbere.desktop[1529]: #39 0x7f6bf5a3e3c1 gtk_widget_get_preferred_height
Mar 16 12:02:49 ethmoid io.elementary.cerbere.desktop[1529]: #40 0x7f6bf5afd5f6 gtk_window_get_preferred_height
Mar 16 12:02:49 ethmoid io.elementary.cerbere.desktop[1529]: #41 0x7f6bf5a3e75b gtk_widget_query_size_for_orientation
Mar 16 12:02:49 ethmoid io.elementary.cerbere.desktop[1529]: #42 0x7f6bf5a3eec0 gtk_widget_compute_size_for_orientation
Mar 16 12:02:49 ethmoid io.elementary.cerbere.desktop[1529]: #43 0x7f6bf5a3f1f5 gtk_widget_get_preferred_height_and_baseline_for_width
Mar 16 12:02:49 ethmoid io.elementary.cerbere.desktop[1529]: #44 0x7f6bf5a3f343 _gtk_widget_get_preferred_size_and_baseline
Mar 16 12:02:49 ethmoid io.elementary.cerbere.desktop[1529]: #45 0x7f6bf5aff034 gtk_window_compute_configure_request
Mar 16 12:02:49 ethmoid io.elementary.cerbere.desktop[1529]: #46 0x7f6bf5b033fa gtk_window_realize
Mar 16 12:02:49 ethmoid io.elementary.cerbere.desktop[1529]: #47 0x7f6bf69d0d5d g_closure_invoke
Mar 16 12:02:49 ethmoid io.elementary.cerbere.desktop[1529]: #48 0x7f6bf69e3ccc signal_emit_unlocked_R
Mar 16 12:02:49 ethmoid io.elementary.cerbere.desktop[1529]: #49 0x7f6bf69eca5e g_signal_emit_valist
Mar 16 12:02:49 ethmoid io.elementary.cerbere.desktop[1529]: #50 0x7f6bf69ed11f g_signal_emit
Mar 16 12:02:49 ethmoid io.elementary.cerbere.desktop[1529]: #51 0x7f6bf5af3ef6 gtk_widget_realize.localalias.119
Mar 16 12:02:49 ethmoid io.elementary.cerbere.desktop[1529]: #52 0x56352ad199dc libgtkui::GtkUi::GtkUi()
Mar 16 12:02:49 ethmoid io.elementary.cerbere.desktop[1529]: #53 0x56352ad1e87b BuildGtkUi()
Mar 16 12:02:49 ethmoid io.elementary.cerbere.desktop[1529]: #54 0x56352abc7805 ChromeBrowserMainExtraPartsViewsLinux::ToolkitInitialized()
Mar 16 12:02:49 ethmoid io.elementary.cerbere.desktop[1529]: #55 0x56352834a92a ChromeBrowserMainParts::ToolkitInitialized()
Mar 16 12:02:49 ethmoid io.elementary.cerbere.desktop[1529]: #56 0x563526560464 content::BrowserMainLoop::InitializeToolkit()
Mar 16 12:02:49 ethmoid io.elementary.cerbere.desktop[1529]: #57 0x5635265611b2 content::BrowserMainRunnerImpl::Initialize()
Mar 16 12:02:49 ethmoid io.elementary.cerbere.desktop[1529]: #58 0x56352655c15d content::BrowserMain()
Mar 16 12:02:49 ethmoid io.elementary.cerbere.desktop[1529]: #59 0x563527fa9e95 content::ContentMainRunnerImpl::RunServiceManager()
Mar 16 12:02:49 ethmoid io.elementary.cerbere.desktop[1529]: #60 0x563527fa9b93 content::ContentMainRunnerImpl::Run()
Mar 16 12:02:49 ethmoid io.elementary.cerbere.desktop[1529]: #61 0x563528004c23 service_manager::Main()
Mar 16 12:02:49 ethmoid io.elementary.cerbere.desktop[1529]: #62 0x563527fa7ea3 content::ContentMain()
Mar 16 12:02:49 ethmoid io.elementary.cerbere.desktop[1529]: #63 0x5635257b3938 ChromeMain
Mar 16 12:02:49 ethmoid io.elementary.cerbere.desktop[1529]: #64 0x7f6bf50f8b8e __libc_start_main
Mar 16 12:02:49 ethmoid io.elementary.cerbere.desktop[1529]: #65 0x5635257b376a _start
Mar 16 12:02:49 ethmoid io.elementary.cerbere.desktop[1529]:   r8: 0000000000000000  r9: 00007fff59ae0190 r10: 0000000000000008 r11: 0000000000000246
Mar 16 12:02:49 ethmoid io.elementary.cerbere.desktop[1529]:  r12: 00007f6bf69bae00 r13: 00007fff59ae03d0 r14: 00007f6bf5bd59c0 r15: 00007f6bf5bd59c0
Mar 16 12:02:49 ethmoid io.elementary.cerbere.desktop[1529]:   di: 0000000000000002  si: 00007fff59ae0190  bp: 0000000000000232  bx: 00000df6fc312000
Mar 16 12:02:49 ethmoid io.elementary.cerbere.desktop[1529]:   dx: 0000000000000000  ax: 0000000000000000  cx: 00007f6bf510bbe0  sp: 00007fff59ae0208
Mar 16 12:02:49 ethmoid io.elementary.cerbere.desktop[1529]:   ip: 00007f6bf510bbe0 efl: 0000000000000246 cgf: 002b000000000033 erf: 0000000000000000
Mar 16 12:02:49 ethmoid io.elementary.cerbere.desktop[1529]:  trp: 0000000000000000 msk: 0000000000000000 cr2: 0000000000000000
Mar 16 12:02:49 ethmoid io.elementary.cerbere.desktop[1529]: [end of stack trace]
Mar 16 12:02:49 ethmoid io.elementary.cerbere.desktop[1529]: Calling _exit(1). Core file will not be generated.
```
**To Reproduce**
Steps to reproduce the behavior:
1. open dino
2. join some chatroom where links are posted
3. click link

**Expected behavior**
link opens in default browser like with other applications

**Additional context**
I'm using the pantheon desktop.

Full config: https://github.com/davidak/nixos-config/blob/master/machines/ethmoid/configuration.nix

@worldofpeace didn't we had this issue before? maybe in combination with some crash? could it be fixed in next stable release?

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.109, NixOS, 19.09.2260.3b9b10e49be (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(root): `"nixos-19.09.2260.3b9b10e49be, nixos-hardware, nixos-unstable-20.09pre216896.0729b8c55e0"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: dino
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/82722
