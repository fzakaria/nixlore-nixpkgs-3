From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opening libreoffice writer's open dialog causes an immediate quit of the application
Date: Mon, 02 Sep 2013 00:28:42 +0000
Message-ID: <759.c23636360@nixpkgs.nixlore.dev>
In-Reply-To: <759@nixpkgs.nixlore.dev>
References: <759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/759#issuecomment-23636360
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried an install of libreoffice-4.0.5.2 using nix-env from nixpkgs. The results were the same. A SEGV in KFileDialog. Though now the KFileDialog instance is from 4.10.5 and the rest of the callstack reflects using 4.0.5.2.

I have tried the "Open..." menu item for other applications and had no issues. EG: kate

I'm going to try clearing all user data/preferences for libreoffice; assuming that is applicable.
```
#0  0x00007f6d205dd63b in KFileDialog::KFileDialog(KUrl const&, QString const&, QWidget*, QWidget*) () from /nix/store/ra6prjii2sqgbn0mr3maa0zbxidbar75-kdelibs-4.10.5/lib/libkio.so.5
#1  0x00007f6d208caa76 in KDE4FilePicker::KDE4FilePicker(com::sun::star::uno::Reference<com::sun::star::uno::XComponentContext> const&) () from /nix/store/wb0vdyv38dinj02v0g46mi32bs9xpw8z-libreoffice-4.0.5.2/lib/libreoffice/program/libvclplug_kde4lo.so
#2  0x00007f6d208d4971 in KDESalInstance::createFilePicker(com::sun::star::uno::Reference<com::sun::star::uno::XComponentContext> const&) () from /nix/store/wb0vdyv38dinj02v0g46mi32bs9xpw8z-libreoffice-4.0.5.2/lib/libreoffice/program/libvclplug_kde4lo.so
#3  0x00007f6d30c3e68e in Application::createFilePicker(com::sun::star::uno::Reference<com::sun::star::uno::XComponentContext> const&) () from /nix/store/wb0vdyv38dinj02v0g46mi32bs9xpw8z-libreoffice-4.0.5.2/lib/libreoffice/program/libvcllo.so
#4  0x00007f6cf79accad in FilePicker_createInstance(com::sun::star::uno::Reference<com::sun::star::uno::XComponentContext> const&) () from /nix/store/wb0vdyv38dinj02v0g46mi32bs9xpw8z-libreoffice-4.0.5.2/lib/libreoffice/program/../program/fpicker.uno.so
#5  0x00007f6d338a98a7 in cppu::OSingleFactoryHelper::createInstanceEveryTime(com::sun::star::uno::Reference<com::sun::star::uno::XComponentContext> const&) ()
   from /nix/store/wb0vdyv38dinj02v0g46mi32bs9xpw8z-libreoffice-4.0.5.2/lib/libreoffice/program/../ure-link/lib/libuno_cppuhelpergcc3.so.3
#6  0x00007f6d338a68db in cppu::OFactoryComponentHelper::createInstanceWithContext(com::sun::star::uno::Reference<com::sun::star::uno::XComponentContext> const&) ()
   from /nix/store/wb0vdyv38dinj02v0g46mi32bs9xpw8z-libreoffice-4.0.5.2/lib/libreoffice/program/../ure-link/lib/libuno_cppuhelpergcc3.so.3
#7  0x00007f6d33893688 in (anonymous namespace)::ServiceManager::createInstanceWithContext(rtl::OUString const&, com::sun::star::uno::Reference<com::sun::star::uno::XComponentContext> const&) ()
   from /nix/store/wb0vdyv38dinj02v0g46mi32bs9xpw8z-libreoffice-4.0.5.2/lib/libreoffice/program/../ure-link/lib/libuno_cppuhelpergcc3.so.3
#8  0x00007f6d33884174 in (anonymous namespace)::ServiceManager::createInstance(rtl::OUString const&) () from /nix/store/wb0vdyv38dinj02v0g46mi32bs9xpw8z-libreoffice-4.0.5.2/lib/libreoffice/program/../ure-link/lib/libuno_cppuhelpergcc3.so.3
#9  0x00007f6d32d3bcac in sfx2::FileDialogHelper_Impl::FileDialogHelper_Impl(sfx2::FileDialogHelper*, short, long, short, Window*, String const&, com::sun::star::uno::Sequence<rtl::OUString> const&) ()
   from /nix/store/wb0vdyv38dinj02v0g46mi32bs9xpw8z-libreoffice-4.0.5.2/lib/libreoffice/program/libsfxlo.so
#10 0x00007f6d32d3f06a in sfx2::FileDialogHelper::FileDialogHelper(short, long, String const&, short, unsigned long, unsigned long, String const&, com::sun::star::uno::Sequence<rtl::OUString> const&) ()
   from /nix/store/wb0vdyv38dinj02v0g46mi32bs9xpw8z-libreoffice-4.0.5.2/lib/libreoffice/program/libsfxlo.so
#11 0x00007f6d32d42660 in sfx2::FileOpenDialog_Impl(short, long, String const&, std::vector<rtl::OUString, std::allocator<rtl::OUString> >&, String&, SfxItemSet*&, String const*, short, String const&, com::sun::star::uno::Sequence<rtl::OUString> const&) ()
   from /nix/store/wb0vdyv38dinj02v0g46mi32bs9xpw8z-libreoffice-4.0.5.2/lib/libreoffice/program/libsfxlo.so
#12 0x00007f6d32c36fee in SfxApplication::OpenDocExec_Impl(SfxRequest&) () from /nix/store/wb0vdyv38dinj02v0g46mi32bs9xpw8z-libreoffice-4.0.5.2/lib/libreoffice/program/libsfxlo.so
#13 0x00007f6d32f1e5d0 in SfxShell::CallExec(void (*)(SfxShell*, SfxRequest&), SfxRequest&) () from /nix/store/wb0vdyv38dinj02v0g46mi32bs9xpw8z-libreoffice-4.0.5.2/lib/libreoffice/program/libsfxlo.so
#14 0x00007f6d32f17f23 in SfxDispatcher::Call_Impl(SfxShell&, SfxSlot const&, SfxRequest&, unsigned char) () from /nix/store/wb0vdyv38dinj02v0g46mi32bs9xpw8z-libreoffice-4.0.5.2/lib/libreoffice/program/libsfxlo.so
#15 0x00007f6d32f1a6b3 in SfxDispatcher::PostMsgHandler(SfxRequest*) () from /nix/store/wb0vdyv38dinj02v0g46mi32bs9xpw8z-libreoffice-4.0.5.2/lib/libreoffice/program/libsfxlo.so
#16 0x00007f6d32f1a5a5 in SfxDispatcher::LinkStubPostMsgHandler(void*, void*) () from /nix/store/wb0vdyv38dinj02v0g46mi32bs9xpw8z-libreoffice-4.0.5.2/lib/libreoffice/program/libsfxlo.so
#17 0x00007f6d32eb67ba in SfxHintPoster::LinkStubDoEvent_Impl(void*, void*) () from /nix/store/wb0vdyv38dinj02v0g46mi32bs9xpw8z-libreoffice-4.0.5.2/lib/libreoffice/program/libsfxlo.so
#18 0x00007f6d30f21d08 in ImplWindowFrameProc(Window*, SalFrame*, unsigned short, void const*) () from /nix/store/wb0vdyv38dinj02v0g46mi32bs9xpw8z-libreoffice-4.0.5.2/lib/libreoffice/program/libvcllo.so
#19 0x00007f6d30f2905e in SalGenericDisplay::DispatchInternalEvent() () from /nix/store/wb0vdyv38dinj02v0g46mi32bs9xpw8z-libreoffice-4.0.5.2/lib/libreoffice/program/libvcllo.so
#20 0x00007f6d208cf001 in SalKDEDisplay::Yield() () from /nix/store/wb0vdyv38dinj02v0g46mi32bs9xpw8z-libreoffice-4.0.5.2/lib/libreoffice/program/libvclplug_kde4lo.so
#21 0x00007f6d1db52c75 in DisplayYield(int, SalX11Display*) () from /nix/store/wb0vdyv38dinj02v0g46mi32bs9xpw8z-libreoffice-4.0.5.2/lib/libreoffice/program/libvclplug_genlo.so
#22 0x00007f6d1db525fc in SalXLib::Yield(bool, bool) () from /nix/store/wb0vdyv38dinj02v0g46mi32bs9xpw8z-libreoffice-4.0.5.2/lib/libreoffice/program/libvclplug_genlo.so
#23 0x00007f6d30c3c121 in Application::Yield(bool) () from /nix/store/wb0vdyv38dinj02v0g46mi32bs9xpw8z-libreoffice-4.0.5.2/lib/libreoffice/program/libvcllo.so
#24 0x00007f6d30c3c1d7 in Application::Execute() () from /nix/store/wb0vdyv38dinj02v0g46mi32bs9xpw8z-libreoffice-4.0.5.2/lib/libreoffice/program/libvcllo.so
#25 0x00007f6d35361330 in desktop::Desktop::Main() () from /nix/store/wb0vdyv38dinj02v0g46mi32bs9xpw8z-libreoffice-4.0.5.2/lib/libreoffice/program/libsofficeapp.so
#26 0x00007f6d30c435a9 in ImplSVMain() () from /nix/store/wb0vdyv38dinj02v0g46mi32bs9xpw8z-libreoffice-4.0.5.2/lib/libreoffice/program/libvcllo.so
#27 0x00007f6d30c43dc5 in SVMain() () from /nix/store/wb0vdyv38dinj02v0g46mi32bs9xpw8z-libreoffice-4.0.5.2/lib/libreoffice/program/libvcllo.so
#28 0x00007f6d35396c65 in soffice_main () from /nix/store/wb0vdyv38dinj02v0g46mi32bs9xpw8z-libreoffice-4.0.5.2/lib/libreoffice/program/libsofficeapp.so
#29 0x000000000040088b in main ()

```
