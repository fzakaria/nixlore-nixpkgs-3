From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opening libreoffice writer's open dialog causes an immediate quit of the application
Date: Sun, 25 Aug 2013 17:13:25 +0000
Message-ID: <759.c23231455@nixpkgs.nixlore.dev>
In-Reply-To: <759@nixpkgs.nixlore.dev>
References: <759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/759#issuecomment-23231455
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing the environment variables listed above had no effect.

backtrace from SIGSEGV:
```
#0  0x00007f9c6412292b in KFileDialog::KFileDialog(KUrl const&, QString const&, QWidget*, QWidget*) () from /nix/store/fs2xkpy417rjbdia1s73fqyp5wjfjg9i-kdelibs-4.7.4/lib/libkio.so.5
#1  0x00007f9c64412696 in KDE4FilePicker::KDE4FilePicker(com::sun::star::uno::Reference<com::sun::star::uno::XComponentContext> const&) () from /nix/store/53l39a80ms2zsl5hlcnadn28mvjsw202-libreoffice-3.6.2.2/lib/libreoffice/program/libvclplug_kde4lo.so
#2  0x00007f9c6441c731 in KDESalInstance::createFilePicker(com::sun::star::uno::Reference<com::sun::star::uno::XComponentContext> const&) () from /nix/store/53l39a80ms2zsl5hlcnadn28mvjsw202-libreoffice-3.6.2.2/lib/libreoffice/program/libvclplug_kde4lo.so
#3  0x00007f9c726d6b7e in Application::createFilePicker(com::sun::star::uno::Reference<com::sun::star::uno::XComponentContext> const&) () from /nix/store/53l39a80ms2zsl5hlcnadn28mvjsw202-libreoffice-3.6.2.2/lib/libreoffice/program/libvcllo.so
#4  0x00007f9c3ac98c0d in FilePicker_createInstance(com::sun::star::uno::Reference<com::sun::star::uno::XComponentContext> const&) () from /nix/store/53l39a80ms2zsl5hlcnadn28mvjsw202-libreoffice-3.6.2.2/lib/libreoffice/program/../program/fpicker.uno.so
#5  0x00007f9c752ddda7 in cppu::OSingleFactoryHelper::createInstanceEveryTime(com::sun::star::uno::Reference<com::sun::star::uno::XComponentContext> const&) ()
   from /nix/store/53l39a80ms2zsl5hlcnadn28mvjsw202-libreoffice-3.6.2.2/lib/libreoffice/program/../ure-link/lib/libuno_cppuhelpergcc3.so.3
#6  0x00007f9c752dd79b in cppu::OFactoryComponentHelper::createInstanceWithContext(com::sun::star::uno::Reference<com::sun::star::uno::XComponentContext> const&) ()
   from /nix/store/53l39a80ms2zsl5hlcnadn28mvjsw202-libreoffice-3.6.2.2/lib/libreoffice/program/../ure-link/lib/libuno_cppuhelpergcc3.so.3
#7  0x00007f9c752be97c in (anonymous namespace)::ServiceManager::createInstanceWithContext(rtl::OUString const&, com::sun::star::uno::Reference<com::sun::star::uno::XComponentContext> const&) ()
   from /nix/store/53l39a80ms2zsl5hlcnadn28mvjsw202-libreoffice-3.6.2.2/lib/libreoffice/program/../ure-link/lib/libuno_cppuhelpergcc3.so.3
#8  0x00007f9c752b87c4 in (anonymous namespace)::ServiceManager::createInstance(rtl::OUString const&) () from /nix/store/53l39a80ms2zsl5hlcnadn28mvjsw202-libreoffice-3.6.2.2/lib/libreoffice/program/../ure-link/lib/libuno_cppuhelpergcc3.so.3
#9  0x00007f9c74797cdc in sfx2::FileDialogHelper_Impl::FileDialogHelper_Impl(sfx2::FileDialogHelper*, short, long, short, Window*, String const&, com::sun::star::uno::Sequence<rtl::OUString> const&) ()
   from /nix/store/53l39a80ms2zsl5hlcnadn28mvjsw202-libreoffice-3.6.2.2/lib/libreoffice/program/libsfxlo.so
#10 0x00007f9c7479ac5a in sfx2::FileDialogHelper::FileDialogHelper(short, long, String const&, short, unsigned long, unsigned long, String const&, com::sun::star::uno::Sequence<rtl::OUString> const&) ()
   from /nix/store/53l39a80ms2zsl5hlcnadn28mvjsw202-libreoffice-3.6.2.2/lib/libreoffice/program/libsfxlo.so
#11 0x00007f9c7479e120 in sfx2::FileOpenDialog_Impl(short, long, String const&, std::vector<rtl::OUString, std::allocator<rtl::OUString> >&, String&, SfxItemSet*&, String const*, short, String const&, com::sun::star::uno::Sequence<rtl::OUString> const&) ()
   from /nix/store/53l39a80ms2zsl5hlcnadn28mvjsw202-libreoffice-3.6.2.2/lib/libreoffice/program/libsfxlo.so
#12 0x00007f9c746aa70e in SfxApplication::OpenDocExec_Impl(SfxRequest&) () from /nix/store/53l39a80ms2zsl5hlcnadn28mvjsw202-libreoffice-3.6.2.2/lib/libreoffice/program/libsfxlo.so
#13 0x00007f9c747436c7 in SfxDispatcher::Call_Impl(SfxShell&, SfxSlot const&, SfxRequest&, unsigned char) () from /nix/store/53l39a80ms2zsl5hlcnadn28mvjsw202-libreoffice-3.6.2.2/lib/libreoffice/program/libsfxlo.so
#14 0x00007f9c74746d42 in SfxDispatcher::Execute(unsigned short, unsigned short, SfxPoolItem const*, ...) () from /nix/store/53l39a80ms2zsl5hlcnadn28mvjsw202-libreoffice-3.6.2.2/lib/libreoffice/program/libsfxlo.so
#15 0x00007f9c4d215c61 in SwDocShell::Execute(SfxRequest&) () from /nix/store/53l39a80ms2zsl5hlcnadn28mvjsw202-libreoffice-3.6.2.2/lib/libreoffice/program/../program/libswlo.so
#16 0x00007f9c747436c7 in SfxDispatcher::Call_Impl(SfxShell&, SfxSlot const&, SfxRequest&, unsigned char) () from /nix/store/53l39a80ms2zsl5hlcnadn28mvjsw202-libreoffice-3.6.2.2/lib/libreoffice/program/libsfxlo.so
#17 0x00007f9c7473e0e4 in SfxBindings::Execute_Impl(SfxRequest&, SfxSlot const*, SfxShell*) () from /nix/store/53l39a80ms2zsl5hlcnadn28mvjsw202-libreoffice-3.6.2.2/lib/libreoffice/program/libsfxlo.so
#18 0x00007f9c74769329 in SfxDispatchController_Impl::dispatch(com::sun::star::util::URL const&, com::sun::star::uno::Sequence<com::sun::star::beans::PropertyValue> const&, com::sun::star::uno::Reference<com::sun::star::frame::XDispatchResultListener> const&) ()
   from /nix/store/53l39a80ms2zsl5hlcnadn28mvjsw202-libreoffice-3.6.2.2/lib/libreoffice/program/libsfxlo.so
#19 0x00007f9c7476ab84 in SfxOfficeDispatch::dispatch(com::sun::star::util::URL const&, com::sun::star::uno::Sequence<com::sun::star::beans::PropertyValue> const&) ()
   from /nix/store/53l39a80ms2zsl5hlcnadn28mvjsw202-libreoffice-3.6.2.2/lib/libreoffice/program/libsfxlo.so
#20 0x00007f9c4fcf21fe in framework::MenuBarManager::Select(Menu*) () from /nix/store/53l39a80ms2zsl5hlcnadn28mvjsw202-libreoffice-3.6.2.2/lib/libreoffice/program/../program/libfwklo.so
#21 0x00007f9c728de020 in Menu::Select() () from /nix/store/53l39a80ms2zsl5hlcnadn28mvjsw202-libreoffice-3.6.2.2/lib/libreoffice/program/libvcllo.so
#22 0x00007f9c728d9bd5 in Menu::LinkStubImplCallSelect(void*, void*) () from /nix/store/53l39a80ms2zsl5hlcnadn28mvjsw202-libreoffice-3.6.2.2/lib/libreoffice/program/libvcllo.so
#23 0x00007f9c72956df8 in ImplWindowFrameProc(Window*, SalFrame*, unsigned short, void const*) () from /nix/store/53l39a80ms2zsl5hlcnadn28mvjsw202-libreoffice-3.6.2.2/lib/libreoffice/program/libvcllo.so
#24 0x00007f9c7295f90e in SalGenericDisplay::DispatchInternalEvent() () from /nix/store/53l39a80ms2zsl5hlcnadn28mvjsw202-libreoffice-3.6.2.2/lib/libreoffice/program/libvcllo.so
#25 0x00007f9c64416e31 in SalKDEDisplay::Yield() () from /nix/store/53l39a80ms2zsl5hlcnadn28mvjsw202-libreoffice-3.6.2.2/lib/libreoffice/program/libvclplug_kde4lo.so
#26 0x00007f9c61cd45e5 in DisplayYield(int, SalX11Display*) () from /nix/store/53l39a80ms2zsl5hlcnadn28mvjsw202-libreoffice-3.6.2.2/lib/libreoffice/program/libvclplug_genlo.so
#27 0x00007f9c61cd3f7c in SalXLib::Yield(bool, bool) () from /nix/store/53l39a80ms2zsl5hlcnadn28mvjsw202-libreoffice-3.6.2.2/lib/libreoffice/program/libvclplug_genlo.so
#28 0x00007f9c726d4661 in Application::Yield(bool) () from /nix/store/53l39a80ms2zsl5hlcnadn28mvjsw202-libreoffice-3.6.2.2/lib/libreoffice/program/libvcllo.so
#29 0x00007f9c726d4717 in Application::Execute() () from /nix/store/53l39a80ms2zsl5hlcnadn28mvjsw202-libreoffice-3.6.2.2/lib/libreoffice/program/libvcllo.so
#30 0x00007f9c76db2fd0 in desktop::Desktop::Main() () from /nix/store/53l39a80ms2zsl5hlcnadn28mvjsw202-libreoffice-3.6.2.2/lib/libreoffice/program/libsofficeapp.so
#31 0x00007f9c726de279 in ImplSVMain() () from /nix/store/53l39a80ms2zsl5hlcnadn28mvjsw202-libreoffice-3.6.2.2/lib/libreoffice/program/libvcllo.so
#32 0x00007f9c726deba5 in SVMain() () from /nix/store/53l39a80ms2zsl5hlcnadn28mvjsw202-libreoffice-3.6.2.2/lib/libreoffice/program/libvcllo.so
#33 0x00007f9c76de5216 in soffice_main () from /nix/store/53l39a80ms2zsl5hlcnadn28mvjsw202-libreoffice-3.6.2.2/lib/libreoffice/program/libsofficeapp.so
#34 0x000000000040082b in main ()
```
