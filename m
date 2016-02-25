From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libreoffice crashes when trying to open or save file
Date: Thu, 25 Feb 2016 16:11:52 +0000
Message-ID: <13452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13452
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: not yet fully on master, will retry once I am.
Update2: It’s still happening on master.

nixpkgs/master

When hitting `open` or `save as` or similar from inside the program, it crashes. Not when using `save` with an already saved file, so I assume it’s because of the dialogue that should open.

trace:

```
Fatal exception: Signal 5
Stack:
/nix/store/lxk07d81vp7ak2dqb9ailwwxm4bxamb1-libreoffice-5.1.0.3/lib/libreoffice/program/libuno_sal.so.3(+0x3a890)[0x7f56af6e0890]
/nix/store/lxk07d81vp7ak2dqb9ailwwxm4bxamb1-libreoffice-5.1.0.3/lib/libreoffice/program/libuno_sal.so.3(+0x3ac23)[0x7f56af6e0c23]
/nix/store/lxk07d81vp7ak2dqb9ailwwxm4bxamb1-libreoffice-5.1.0.3/lib/libreoffice/program/libuno_sal.so.3(+0x3ad58)[0x7f56af6e0d58]
/nix/store/n2wxp513rr00f6hr2dy0waqahns49dch-glibc-2.21/lib/libc.so.6(+0x33340)[0x7f56aec31340]
/nix/store/550xwzx0via3yj1mgm2nkvdxqi66vqrr-glib-2.46.2/lib/libglib-2.0.so.0(g_logv+0x1c0)[0x7f56a1ba9100]
/nix/store/550xwzx0via3yj1mgm2nkvdxqi66vqrr-glib-2.46.2/lib/libglib-2.0.so.0(g_log+0x82)[0x7f56a1ba9332]
/nix/store/550xwzx0via3yj1mgm2nkvdxqi66vqrr-glib-2.46.2/lib/libgio-2.0.so.0(+0xbcf82)[0x7f56a219df82]
/nix/store/550xwzx0via3yj1mgm2nkvdxqi66vqrr-glib-2.46.2/lib/libgobject-2.0.so.0(+0x154a9)[0x7f56a1ea54a9]
/nix/store/550xwzx0via3yj1mgm2nkvdxqi66vqrr-glib-2.46.2/lib/libgobject-2.0.so.0(g_object_new_valist+0x3d5)[0x7f56a1ea6ed5]
/nix/store/550xwzx0via3yj1mgm2nkvdxqi66vqrr-glib-2.46.2/lib/libgobject-2.0.so.0(g_object_new+0xd4)[0x7f56a1ea71e4]
/nix/store/06sa7312390qnnl1m6vadml3k8d93icv-gtk+3-3.18.5/lib/libgtk-3.so.0(+0x1a5a1c)[0x7f5690ed5a1c]
/nix/store/06sa7312390qnnl1m6vadml3k8d93icv-gtk+3-3.18.5/lib/libgtk-3.so.0(+0x1a8460)[0x7f5690ed8460]
/nix/store/06sa7312390qnnl1m6vadml3k8d93icv-gtk+3-3.18.5/lib/libgtk-3.so.0(+0x1a35b4)[0x7f5690ed35b4]
/nix/store/550xwzx0via3yj1mgm2nkvdxqi66vqrr-glib-2.46.2/lib/libgobject-2.0.so.0(g_closure_invoke+0x145)[0x7f56a1e9ffc5]
/nix/store/550xwzx0via3yj1mgm2nkvdxqi66vqrr-glib-2.46.2/lib/libgobject-2.0.so.0(+0x21bc1)[0x7f56a1eb1bc1]
/nix/store/550xwzx0via3yj1mgm2nkvdxqi66vqrr-glib-2.46.2/lib/libgobject-2.0.so.0(g_signal_emit_valist+0xf86)[0x7f56a1eba476]
/nix/store/550xwzx0via3yj1mgm2nkvdxqi66vqrr-glib-2.46.2/lib/libgobject-2.0.so.0(g_signal_emit_by_name+0x4ea)[0x7f56a1ebab9a]
/nix/store/550xwzx0via3yj1mgm2nkvdxqi66vqrr-glib-2.46.2/lib/libgobject-2.0.so.0(g_object_set_property+0x20b)[0x7f56a1ea7f3b]
/nix/store/550xwzx0via3yj1mgm2nkvdxqi66vqrr-glib-2.46.2/lib/libgobject-2.0.so.0(g_object_set_valist+0x21b)[0x7f56a1ea741b]
/nix/store/550xwzx0via3yj1mgm2nkvdxqi66vqrr-glib-2.46.2/lib/libgobject-2.0.so.0(g_object_set+0xcf)[0x7f56a1ea7c3f]
/nix/store/lxk07d81vp7ak2dqb9ailwwxm4bxamb1-libreoffice-5.1.0.3/lib/libreoffice/program/libvclplug_gtk3lo.so(+0x48e80)[0x7f5691690e80]
/nix/store/lxk07d81vp7ak2dqb9ailwwxm4bxamb1-libreoffice-5.1.0.3/lib/libreoffice/program/libvclplug_gtk3lo.so(+0x4a112)[0x7f5691692112]
/nix/store/lxk07d81vp7ak2dqb9ailwwxm4bxamb1-libreoffice-5.1.0.3/lib/libreoffice/program/libvcllo.so(_ZN11Application16createFilePickerERKN3com3sun4star3uno9ReferenceINS3_17XComponentContextEEE+0x48)[0x7f56a9360e48]
/nix/store/lxk07d81vp7ak2dqb9ailwwxm4bxamb1-libreoffice-5.1.0.3/lib/libreoffice/program/libsvtlo.so(+0x30525d)[0x7f56aa8c325d]
/nix/store/lxk07d81vp7ak2dqb9ailwwxm4bxamb1-libreoffice-5.1.0.3/lib/libreoffice/program/libuno_cppuhelpergcc3.so.3(+0x47540)[0x7f56ad056540]
/nix/store/lxk07d81vp7ak2dqb9ailwwxm4bxamb1-libreoffice-5.1.0.3/lib/libreoffice/program/libuno_cppuhelpergcc3.so.3(+0x4f4fb)[0x7f56ad05e4fb]
/nix/store/lxk07d81vp7ak2dqb9ailwwxm4bxamb1-libreoffice-5.1.0.3/lib/libreoffice/program/libuno_cppuhelpergcc3.so.3(+0x8dce4)[0x7f56ad09cce4]
/nix/store/lxk07d81vp7ak2dqb9ailwwxm4bxamb1-libreoffice-5.1.0.3/lib/libreoffice/program/libuno_cppuhelpergcc3.so.3(+0x93aa0)[0x7f56ad0a2aa0]
/nix/store/lxk07d81vp7ak2dqb9ailwwxm4bxamb1-libreoffice-5.1.0.3/lib/libreoffice/program/libuno_cppuhelpergcc3.so.3(+0x8bd54)[0x7f56ad09ad54]
/nix/store/lxk07d81vp7ak2dqb9ailwwxm4bxamb1-libreoffice-5.1.0.3/lib/libreoffice/program/libsfxlo.so(+0x26b870)[0x7f56abc64870]
/nix/store/lxk07d81vp7ak2dqb9ailwwxm4bxamb1-libreoffice-5.1.0.3/lib/libreoffice/program/libsfxlo.so(_ZN4sfx216FileDialogHelperC2EslRKN3rtl8OUStringEs14SfxFilterFlagsS5_S4_RKN3com3sun4star3uno8SequenceIS2_EE+0x9d)[0x7f56abc670ad]
/nix/store/lxk07d81vp7ak2dqb9ailwwxm4bxamb1-libreoffice-5.1.0.3/lib/libreoffice/program/libsfxlo.so(+0x349487)[0x7f56abd42487]
/nix/store/lxk07d81vp7ak2dqb9ailwwxm4bxamb1-libreoffice-5.1.0.3/lib/libreoffice/program/libsfxlo.so(+0x34dd50)[0x7f56abd46d50]
/nix/store/lxk07d81vp7ak2dqb9ailwwxm4bxamb1-libreoffice-5.1.0.3/lib/libreoffice/program/libsfxlo.so(+0x3711ed)[0x7f56abd6a1ed]
/nix/store/lxk07d81vp7ak2dqb9ailwwxm4bxamb1-libreoffice-5.1.0.3/lib/libreoffice/program/libsfxlo.so(+0x1dc859)[0x7f56abbd5859]
/nix/store/lxk07d81vp7ak2dqb9ailwwxm4bxamb1-libreoffice-5.1.0.3/lib/libreoffice/program/libsfxlo.so(+0x1d968c)[0x7f56abbd268c]
/nix/store/lxk07d81vp7ak2dqb9ailwwxm4bxamb1-libreoffice-5.1.0.3/lib/libreoffice/program/libsfxlo.so(+0x21dc1c)[0x7f56abc16c1c]
/nix/store/lxk07d81vp7ak2dqb9ailwwxm4bxamb1-libreoffice-5.1.0.3/lib/libreoffice/program/libsfxlo.so(+0x2204a9)[0x7f56abc194a9]
/nix/store/lxk07d81vp7ak2dqb9ailwwxm4bxamb1-libreoffice-5.1.0.3/lib/libreoffice/program/../program/libfwklo.so(+0x21eecf)[0x7f5686e13ecf]
/nix/store/lxk07d81vp7ak2dqb9ailwwxm4bxamb1-libreoffice-5.1.0.3/lib/libreoffice/program/libvcllo.so(_ZN4Menu6SelectEv+0x77)[0x7f56a90ee1d7]
/nix/store/lxk07d81vp7ak2dqb9ailwwxm4bxamb1-libreoffice-5.1.0.3/lib/libreoffice/program/libvcllo.so(+0x229253)[0x7f56a915a253]
/nix/store/lxk07d81vp7ak2dqb9ailwwxm4bxamb1-libreoffice-5.1.0.3/lib/libreoffice/program/libvcllo.so(_ZN17SalGenericDisplay21DispatchInternalEventEv+0x71)[0x7f56a93d4111]
/nix/store/lxk07d81vp7ak2dqb9ailwwxm4bxamb1-libreoffice-5.1.0.3/lib/libreoffice/program/libvclplug_gtk3lo.so(+0x3c629)[0x7f5691684629]
/nix/store/lxk07d81vp7ak2dqb9ailwwxm4bxamb1-libreoffice-5.1.0.3/lib/libreoffice/program/libvclplug_gtk3lo.so(+0x3c6a1)[0x7f56916846a1]
/nix/store/550xwzx0via3yj1mgm2nkvdxqi66vqrr-glib-2.46.2/lib/libglib-2.0.so.0(g_main_context_dispatch+0x13d)[0x7f56a1ba2a3d]
/nix/store/550xwzx0via3yj1mgm2nkvdxqi66vqrr-glib-2.46.2/lib/libglib-2.0.so.0(+0x48dd8)[0x7f56a1ba2dd8]
/nix/store/550xwzx0via3yj1mgm2nkvdxqi66vqrr-glib-2.46.2/lib/libglib-2.0.so.0(g_main_context_iteration+0x2c)[0x7f56a1ba2e7c]
/nix/store/lxk07d81vp7ak2dqb9ailwwxm4bxamb1-libreoffice-5.1.0.3/lib/libreoffice/program/libvclplug_gtk3lo.so(+0x3bb67)[0x7f5691683b67]
/nix/store/lxk07d81vp7ak2dqb9ailwwxm4bxamb1-libreoffice-5.1.0.3/lib/libreoffice/program/libvcllo.so(_ZN11Application5YieldEv+0x51)[0x7f56a935e7a1]
/nix/store/lxk07d81vp7ak2dqb9ailwwxm4bxamb1-libreoffice-5.1.0.3/lib/libreoffice/program/libvcllo.so(_ZN11Application7ExecuteEv+0x45)[0x7f56a9360a75]
/nix/store/lxk07d81vp7ak2dqb9ailwwxm4bxamb1-libreoffice-5.1.0.3/lib/libreoffice/program/libsofficeapp.so(+0x289fc)[0x7f56af4369fc]
/nix/store/lxk07d81vp7ak2dqb9ailwwxm4bxamb1-libreoffice-5.1.0.3/lib/libreoffice/program/libvcllo.so(+0x4330c1)[0x7f56a93640c1]
/nix/store/lxk07d81vp7ak2dqb9ailwwxm4bxamb1-libreoffice-5.1.0.3/lib/libreoffice/program/libvcllo.so(_Z6SVMainv+0x22)[0x7f56a9364112]
/nix/store/lxk07d81vp7ak2dqb9ailwwxm4bxamb1-libreoffice-5.1.0.3/lib/libreoffice/program/libsofficeapp.so(soffice_main+0xa2)[0x7f56af45ab92]
/nix/store/lxk07d81vp7ak2dqb9ailwwxm4bxamb1-libreoffice-5.1.0.3/lib/libreoffice/program/soffice.bin[0x4008db]
/nix/store/n2wxp513rr00f6hr2dy0waqahns49dch-glibc-2.21/lib/libc.so.6(__libc_start_main+0xf5)[0x7f56aec1e995]
/nix/store/lxk07d81vp7ak2dqb9ailwwxm4bxamb1-libreoffice-5.1.0.3/lib/libreoffice/program/soffice.bin[0x400919]
```

cc @viric

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13452
