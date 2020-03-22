From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't open links from Dino in Chromium
Date: Sun, 22 Mar 2020 21:34:35 +0000
Message-ID: <82722.c602276930@nixpkgs.nixlore.dev>
In-Reply-To: <82722@nixpkgs.nixlore.dev>
References: <82722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82722#issuecomment-602276930
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same with Fractal (Gtk Matrix Client):
```
[davidak@X230:~]$ fractal 
fractal_gtk::app::backend_loop: Query error: RoomDetail(Err(MatrixError(Object({"errcode": String("M_NOT_FOUND"), "error": String("Event not found.")}))))
Fontconfig warning: "/etc/fonts/fonts.conf", line 86: unknown element "blank"

(chromium:2147): Gtk-WARNING **: 22:30:51.090: Could not load a pixbuf from icon theme.
This may indicate that pixbuf loaders or the mime database could not be found.
**
Gtk:ERROR:../gtk/gtkiconhelper.c:494:ensure_surface_for_gicon: assertion failed (error == NULL): Failed to load /nix/store/48h8wfjff0szkcnhld67zygf458inw0b-elementary-icon-theme-5.0.4/share/icons/elementary/status/16/image-missing.svg: Unable to load image-loading module: /nix/store/18l8ly5235r94s2rr122i3cfichccxqn-librsvg-2.46.4/lib/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-svg.so: /nix/store/wx1vk75bpdr65g6xwxbj4rw0pk04v5j3-glibc-2.27/lib/libm.so.6: version `GLIBC_2.29' not found (required by /nix/store/18l8ly5235r94s2rr122i3cfichccxqn-librsvg-2.46.4/lib/librsvg-2.so.2) (gdk-pixbuf-error-quark, 5)
Received signal 6
#0 0x55e020e9b159 base::debug::CollectStackTrace()
#1 0x55e020e07643 base::debug::StackTrace::StackTrace()
#2 0x55e020e9acf1 base::debug::(anonymous namespace)::StackDumpSignalHandler()
#3 0x7fd80873a860 <unknown>
#4 0x7fd806c3fbe0 __GI_raise
#5 0x7fd806c40dc1 __GI_abort
#6 0x7fd8083ebdc3 g_assertion_message.cold.16
#7 0x7fd8084470ce g_assertion_message_error
#8 0x7fd8074a0c25 ensure_surface_for_gicon
#9 0x7fd8074a12d7 gtk_icon_helper_load_surface
#10 0x7fd8074a13f4 gtk_icon_helper_ensure_surface.part.4
#11 0x7fd8074a15d8 _gtk_icon_helper_get_size
#12 0x7fd8074b4c6d gtk_image_get_content_size
#13 0x7fd8074145b3 gtk_css_custom_gadget_get_preferred_size
#14 0x7fd807418731 gtk_css_gadget_get_preferred_size
#15 0x7fd8074b53d3 gtk_image_get_preferred_height_and_baseline_for_width
#16 0x7fd807572ca1 gtk_widget_query_size_for_orientation
#17 0x7fd807572ec0 gtk_widget_compute_size_for_orientation
#18 0x7fd8075731f5 gtk_widget_get_preferred_height_and_baseline_for_width
#19 0x7fd8074145b3 gtk_css_custom_gadget_get_preferred_size
#20 0x7fd807418731 gtk_css_gadget_get_preferred_size
#21 0x7fd8073d0b43 gtk_button_get_preferred_height_and_baseline_for_width
#22 0x7fd807572ca1 gtk_widget_query_size_for_orientation
#23 0x7fd807572ec0 gtk_widget_compute_size_for_orientation
#24 0x7fd8075731f5 gtk_widget_get_preferred_height_and_baseline_for_width
#25 0x7fd8073c35c4 gtk_box_get_content_size
#26 0x7fd8074145b3 gtk_css_custom_gadget_get_preferred_size
#27 0x7fd807418731 gtk_css_gadget_get_preferred_size
#28 0x7fd8073c3f63 gtk_box_get_preferred_height_and_baseline_for_width
#29 0x7fd807572ca1 gtk_widget_query_size_for_orientation
#30 0x7fd807572ec0 gtk_widget_compute_size_for_orientation
#31 0x7fd8075723c1 gtk_widget_get_preferred_height
#32 0x7fd80749c614 add_child_size
#33 0x7fd80749c926 gtk_header_bar_get_content_size
#34 0x7fd8074145b3 gtk_css_custom_gadget_get_preferred_size
#35 0x7fd807418731 gtk_css_gadget_get_preferred_size
#36 0x7fd80749c3ed gtk_header_bar_get_preferred_height
#37 0x7fd80757275b gtk_widget_query_size_for_orientation
#38 0x7fd807572ec0 gtk_widget_compute_size_for_orientation
#39 0x7fd8075723c1 gtk_widget_get_preferred_height
#40 0x7fd8076315f6 gtk_window_get_preferred_height
#41 0x7fd80757275b gtk_widget_query_size_for_orientation
#42 0x7fd807572ec0 gtk_widget_compute_size_for_orientation
#43 0x7fd8075731f5 gtk_widget_get_preferred_height_and_baseline_for_width
#44 0x7fd807573343 _gtk_widget_get_preferred_size_and_baseline
#45 0x7fd807633034 gtk_window_compute_configure_request
#46 0x7fd8076373fa gtk_window_realize
#47 0x7fd808504d5d g_closure_invoke
#48 0x7fd808517ccc signal_emit_unlocked_R
#49 0x7fd808520a5e g_signal_emit_valist
#50 0x7fd80852111f g_signal_emit
#51 0x7fd807627ef6 gtk_widget_realize.localalias.119
#52 0x55e0236f69dc libgtkui::GtkUi::GtkUi()
#53 0x55e0236fb87b BuildGtkUi()
#54 0x55e0235a4805 ChromeBrowserMainExtraPartsViewsLinux::ToolkitInitialized()
#55 0x55e020d2792a ChromeBrowserMainParts::ToolkitInitialized()
#56 0x55e01ef3d464 content::BrowserMainLoop::InitializeToolkit()
#57 0x55e01ef3e1b2 content::BrowserMainRunnerImpl::Initialize()
#58 0x55e01ef3915d content::BrowserMain()
#59 0x55e020986e95 content::ContentMainRunnerImpl::RunServiceManager()
#60 0x55e020986b93 content::ContentMainRunnerImpl::Run()
#61 0x55e0209e1c23 service_manager::Main()
#62 0x55e020984ea3 content::ContentMain()
#63 0x55e01e190938 ChromeMain
#64 0x7fd806c2cb8e __libc_start_main
#65 0x55e01e19076a _start
  r8: 0000000000000000  r9: 00007ffc1a84c8f0 r10: 0000000000000008 r11: 0000000000000246
 r12: 00007fd8084eee00 r13: 00007ffc1a84cb30 r14: 00007fd8077099c0 r15: 00007fd8077099c0
  di: 0000000000000002  si: 00007ffc1a84c8f0  bp: 0000000000000263  bx: 00003d0f83d18a00
  dx: 0000000000000000  ax: 0000000000000000  cx: 00007fd806c3fbe0  sp: 00007ffc1a84c968
  ip: 00007fd806c3fbe0 efl: 0000000000000246 cgf: 002b000000000033 erf: 0000000000000000
 trp: 0000000000000000 msk: 0000000000000000 cr2: 0000000000000000
[end of stack trace]
Calling _exit(1). Core file will not be generated.
```
---

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.107, NixOS, 19.09.2284.bf7c0f0461e (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(davidak): `""`
 - channels(root): `"nixos-19.09.2284.bf7c0f0461e, nixos-hardware, nixos-unstable-20.09pre217537.d96bd3394b7"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
