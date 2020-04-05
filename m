From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: With ibus enabled, some programs take 25 seconds to start, waiting on dbus
Date: Sun, 05 Apr 2020 18:58:41 +0000
Message-ID: <75120.c609465078@nixpkgs.nixlore.dev>
In-Reply-To: <75120@nixpkgs.nixlore.dev>
References: <75120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75120#issuecomment-609465078
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have similar symptoms with libre office impress (the window comes up, but freezes for 25 seconds) but none of the workarounds I have has any effect.
* Setting IBUS_USE_PORTAL
* Emptying GTK_IM_MODULE
* removing gvfs from GIO_EXTRA_MODULES

The backtrace at freeze time is not very helpful:

<pre>
Thread 6 (Thread 0x7f365704d700 (LWP 3596)):
#0  0x00007f36830ccb39 in poll () from /nix/store/sc7lh1dhvd7fg28d7dxwsqzfcinnr6j5-glibc-2.30/lib/libc.so.6
#1  0x00007f367b436260 in httpAddrConnect2 () from /nix/store/0jm6nkj4r1ww3wjlmcavx08kg5n5hhrd-cups-2.3.1-lib/lib/libcups.so.2
#2  0x00007f367b435147 in httpReconnect2 () from /nix/store/0jm6nkj4r1ww3wjlmcavx08kg5n5hhrd-cups-2.3.1-lib/lib/libcups.so.2
#3  0x00007f367b43520c in httpConnect2 () from /nix/store/0jm6nkj4r1ww3wjlmcavx08kg5n5hhrd-cups-2.3.1-lib/lib/libcups.so.2
#4  0x00007f367b43525c in httpConnectEncrypt () from /nix/store/0jm6nkj4r1ww3wjlmcavx08kg5n5hhrd-cups-2.3.1-lib/lib/libcups.so.2
#5  0x00007f367fb10314 in psp::CUPSManager::runDests() () from /nix/store/szpc8jc5zhihcvpwdn482bx6rsmmpp32-libreoffice-6.2.6.2/lib/libreoffice/program/libvcllo.so
#6  0x00007f36832a9ee9 in osl_thread_start_Impl(void*) () from /nix/store/szpc8jc5zhihcvpwdn482bx6rsmmpp32-libreoffice-6.2.6.2/lib/libreoffice/program/libuno_sal.so.3
#7  0x00007f3682fc5edd in start_thread () from /nix/store/sc7lh1dhvd7fg28d7dxwsqzfcinnr6j5-glibc-2.30/lib/libpthread.so.0
#8  0x00007f36830d69bf in clone () from /nix/store/sc7lh1dhvd7fg28d7dxwsqzfcinnr6j5-glibc-2.30/lib/libc.so.6

Thread 5 (Thread 0x7f3672814700 (LWP 3589)):
#0  0x00007f36830d1869 in syscall () from /nix/store/sc7lh1dhvd7fg28d7dxwsqzfcinnr6j5-glibc-2.30/lib/libc.so.6
#1  0x00007f367b7f8272 in g_cond_wait_until () from /nix/store/0p14cgi3z48ivf8a0zdjksrl3vqa4y2k-glib-2.62.4/lib/libglib-2.0.so.0
#2  0x00007f367b77e4b1 in g_async_queue_pop_intern_unlocked () from /nix/store/0p14cgi3z48ivf8a0zdjksrl3vqa4y2k-glib-2.62.4/lib/libglib-2.0.so.0
#3  0x00007f367b77eaa2 in g_async_queue_timeout_pop () from /nix/store/0p14cgi3z48ivf8a0zdjksrl3vqa4y2k-glib-2.62.4/lib/libglib-2.0.so.0
#4  0x00007f367b7d63a9 in g_thread_pool_thread_proxy () from /nix/store/0p14cgi3z48ivf8a0zdjksrl3vqa4y2k-glib-2.62.4/lib/libglib-2.0.so.0
#5  0x00007f367b7d5c0d in g_thread_proxy () from /nix/store/0p14cgi3z48ivf8a0zdjksrl3vqa4y2k-glib-2.62.4/lib/libglib-2.0.so.0
#6  0x00007f3682fc5edd in start_thread () from /nix/store/sc7lh1dhvd7fg28d7dxwsqzfcinnr6j5-glibc-2.30/lib/libpthread.so.0
#7  0x00007f36830d69bf in clone () from /nix/store/sc7lh1dhvd7fg28d7dxwsqzfcinnr6j5-glibc-2.30/lib/libc.so.6

Thread 4 (Thread 0x7f36732e7700 (LWP 3588)):
#0  0x00007f36830ccb39 in poll () from /nix/store/sc7lh1dhvd7fg28d7dxwsqzfcinnr6j5-glibc-2.30/lib/libc.so.6
#1  0x00007f367b7acf3e in g_main_context_iterate.isra () from /nix/store/0p14cgi3z48ivf8a0zdjksrl3vqa4y2k-glib-2.62.4/lib/libglib-2.0.so.0
#2  0x00007f367b7ad2a3 in g_main_loop_run () from /nix/store/0p14cgi3z48ivf8a0zdjksrl3vqa4y2k-glib-2.62.4/lib/libglib-2.0.so.0
#3  0x00007f367b9ebb06 in gdbus_shared_thread_func () from /nix/store/0p14cgi3z48ivf8a0zdjksrl3vqa4y2k-glib-2.62.4/lib/libgio-2.0.so.0
#4  0x00007f367b7d5c0d in g_thread_proxy () from /nix/store/0p14cgi3z48ivf8a0zdjksrl3vqa4y2k-glib-2.62.4/lib/libglib-2.0.so.0
#5  0x00007f3682fc5edd in start_thread () from /nix/store/sc7lh1dhvd7fg28d7dxwsqzfcinnr6j5-glibc-2.30/lib/libpthread.so.0
#6  0x00007f36830d69bf in clone () from /nix/store/sc7lh1dhvd7fg28d7dxwsqzfcinnr6j5-glibc-2.30/lib/libc.so.6

Thread 3 (Thread 0x7f3673ae8700 (LWP 3587)):
#0  0x00007f36830ccb39 in poll () from /nix/store/sc7lh1dhvd7fg28d7dxwsqzfcinnr6j5-glibc-2.30/lib/libc.so.6
#1  0x00007f367b7acf3e in g_main_context_iterate.isra () from /nix/store/0p14cgi3z48ivf8a0zdjksrl3vqa4y2k-glib-2.62.4/lib/libglib-2.0.so.0
#2  0x00007f367b7ad05f in g_main_context_iteration () from /nix/store/0p14cgi3z48ivf8a0zdjksrl3vqa4y2k-glib-2.62.4/lib/libglib-2.0.so.0
#3  0x00007f367b7ad0b1 in glib_worker_main () from /nix/store/0p14cgi3z48ivf8a0zdjksrl3vqa4y2k-glib-2.62.4/lib/libglib-2.0.so.0
#4  0x00007f367b7d5c0d in g_thread_proxy () from /nix/store/0p14cgi3z48ivf8a0zdjksrl3vqa4y2k-glib-2.62.4/lib/libglib-2.0.so.0
#5  0x00007f3682fc5edd in start_thread () from /nix/store/sc7lh1dhvd7fg28d7dxwsqzfcinnr6j5-glibc-2.30/lib/libpthread.so.0
#6  0x00007f36830d69bf in clone () from /nix/store/sc7lh1dhvd7fg28d7dxwsqzfcinnr6j5-glibc-2.30/lib/libc.so.6

Thread 2 (Thread 0x7f36789fe700 (LWP 3586)):
#0  0x00007f36830d7967 in accept () from /nix/store/sc7lh1dhvd7fg28d7dxwsqzfcinnr6j5-glibc-2.30/lib/libc.so.6
#1  0x00007f36832a47be in osl_acceptPipe () from /nix/store/szpc8jc5zhihcvpwdn482bx6rsmmpp32-libreoffice-6.2.6.2/lib/libreoffice/program/libuno_sal.so.3
#2  0x00007f36831f4b52 in desktop::PipeIpcThread::execute() () from /nix/store/szpc8jc5zhihcvpwdn482bx6rsmmpp32-libreoffice-6.2.6.2/lib/libreoffice/program/libsofficeapp.so
#3  0x00007f3681ffda77 in salhelper::Thread::run() () from /nix/store/szpc8jc5zhihcvpwdn482bx6rsmmpp32-libreoffice-6.2.6.2/lib/libreoffice/program/libuno_salhelpergcc3.so.3
#4  0x00007f3681ffdbda in threadFunc () from /nix/store/szpc8jc5zhihcvpwdn482bx6rsmmpp32-libreoffice-6.2.6.2/lib/libreoffice/program/libuno_salhelpergcc3.so.3
#5  0x00007f36832a9ee9 in osl_thread_start_Impl(void*) () from /nix/store/szpc8jc5zhihcvpwdn482bx6rsmmpp32-libreoffice-6.2.6.2/lib/libreoffice/program/libuno_sal.so.3
#6  0x00007f3682fc5edd in start_thread () from /nix/store/sc7lh1dhvd7fg28d7dxwsqzfcinnr6j5-glibc-2.30/lib/libpthread.so.0
#7  0x00007f36830d69bf in clone () from /nix/store/sc7lh1dhvd7fg28d7dxwsqzfcinnr6j5-glibc-2.30/lib/libc.so.6

Thread 1 (Thread 0x7f367a49acc0 (LWP 3579)):
#0  0x00007f3682fc7407 in __pthread_timedjoin_ex () from /nix/store/sc7lh1dhvd7fg28d7dxwsqzfcinnr6j5-glibc-2.30/lib/libpthread.so.0
#1  0x00007f367fb1339f in psp::CUPSManager::checkPrintersChanged(bool) () from /nix/store/szpc8jc5zhihcvpwdn482bx6rsmmpp32-libreoffice-6.2.6.2/lib/libreoffice/program/libvcllo.so
--Type <RET> for more, q to quit, c to continue without paging--
#2  0x00007f367fb256d5 in SvpSalInstance::GetPrinterQueueInfo(ImplPrnQueueList*) () from /nix/store/szpc8jc5zhihcvpwdn482bx6rsmmpp32-libreoffice-6.2.6.2/lib/libreoffice/program/libvcllo.so
#3  0x00007f367f9e2e20 in Printer::ImplGetQueueInfo(rtl::OUString const&, rtl::OUString const*) () from /nix/store/szpc8jc5zhihcvpwdn482bx6rsmmpp32-libreoffice-6.2.6.2/lib/libreoffice/program/libvcllo.so
#4  0x00007f367f9e304c in Printer::Printer() () from /nix/store/szpc8jc5zhihcvpwdn482bx6rsmmpp32-libreoffice-6.2.6.2/lib/libreoffice/program/libvcllo.so
#5  0x00007f3681cc5f2c in SfxPrinter::SfxPrinter(std::unique_ptr<SfxItemSet, std::default_delete<SfxItemSet> >&&) () from /nix/store/szpc8jc5zhihcvpwdn482bx6rsmmpp32-libreoffice-6.2.6.2/lib/libreoffice/program/libsfxlo.so
#6  0x00007f3657c2c3d9 in sd::DrawDocShell::GetPrinter(bool) () from /nix/store/szpc8jc5zhihcvpwdn482bx6rsmmpp32-libreoffice-6.2.6.2/lib/libreoffice/program/../program/libsdlo.so
#7  0x00007f3657e332e6 in sd::Window::DataChanged(DataChangedEvent const&) () from /nix/store/szpc8jc5zhihcvpwdn482bx6rsmmpp32-libreoffice-6.2.6.2/lib/libreoffice/program/../program/libsdlo.so
#8  0x00007f367f788bc1 in vcl::Window::NotifyAllChildren(DataChangedEvent&) () from /nix/store/szpc8jc5zhihcvpwdn482bx6rsmmpp32-libreoffice-6.2.6.2/lib/libreoffice/program/libvcllo.so
#9  0x00007f367f788bdc in vcl::Window::NotifyAllChildren(DataChangedEvent&) () from /nix/store/szpc8jc5zhihcvpwdn482bx6rsmmpp32-libreoffice-6.2.6.2/lib/libreoffice/program/libvcllo.so
#10 0x00007f367f788bdc in vcl::Window::NotifyAllChildren(DataChangedEvent&) () from /nix/store/szpc8jc5zhihcvpwdn482bx6rsmmpp32-libreoffice-6.2.6.2/lib/libreoffice/program/libvcllo.so
#11 0x00007f367f788bdc in vcl::Window::NotifyAllChildren(DataChangedEvent&) () from /nix/store/szpc8jc5zhihcvpwdn482bx6rsmmpp32-libreoffice-6.2.6.2/lib/libreoffice/program/libvcllo.so
#12 0x00007f367f788bdc in vcl::Window::NotifyAllChildren(DataChangedEvent&) () from /nix/store/szpc8jc5zhihcvpwdn482bx6rsmmpp32-libreoffice-6.2.6.2/lib/libreoffice/program/libvcllo.so
#13 0x00007f367f788bdc in vcl::Window::NotifyAllChildren(DataChangedEvent&) () from /nix/store/szpc8jc5zhihcvpwdn482bx6rsmmpp32-libreoffice-6.2.6.2/lib/libreoffice/program/libvcllo.so
#14 0x00007f367f788bdc in vcl::Window::NotifyAllChildren(DataChangedEvent&) () from /nix/store/szpc8jc5zhihcvpwdn482bx6rsmmpp32-libreoffice-6.2.6.2/lib/libreoffice/program/libvcllo.so
#15 0x00007f367fa7c32b in Application::NotifyAllWindows(DataChangedEvent&) () from /nix/store/szpc8jc5zhihcvpwdn482bx6rsmmpp32-libreoffice-6.2.6.2/lib/libreoffice/program/libvcllo.so
#16 0x00007f367f811a1b in ImplWindowFrameProc(vcl::Window*, SalEvent, void const*) () from /nix/store/szpc8jc5zhihcvpwdn482bx6rsmmpp32-libreoffice-6.2.6.2/lib/libreoffice/program/libvcllo.so
#17 0x00007f367fa51b2b in SalUserEventList::DispatchUserEvents(bool) () from /nix/store/szpc8jc5zhihcvpwdn482bx6rsmmpp32-libreoffice-6.2.6.2/lib/libreoffice/program/libvcllo.so
#18 0x00007f367a0be237 in call_userEventFn () from /nix/store/szpc8jc5zhihcvpwdn482bx6rsmmpp32-libreoffice-6.2.6.2/lib/libreoffice/program/libvclplug_gtk3lo.so
#19 0x00007f367b7acc1e in g_main_context_dispatch () from /nix/store/0p14cgi3z48ivf8a0zdjksrl3vqa4y2k-glib-2.62.4/lib/libglib-2.0.so.0
#20 0x00007f367b7acfd0 in g_main_context_iterate.isra () from /nix/store/0p14cgi3z48ivf8a0zdjksrl3vqa4y2k-glib-2.62.4/lib/libglib-2.0.so.0
#21 0x00007f367b7ad05f in g_main_context_iteration () from /nix/store/0p14cgi3z48ivf8a0zdjksrl3vqa4y2k-glib-2.62.4/lib/libglib-2.0.so.0
#22 0x00007f367a0bf4cc in GtkSalData::Yield(bool, bool) () from /nix/store/szpc8jc5zhihcvpwdn482bx6rsmmpp32-libreoffice-6.2.6.2/lib/libreoffice/program/libvclplug_gtk3lo.so
#23 0x00007f367fa7b9f2 in ImplYield(bool, bool) () from /nix/store/szpc8jc5zhihcvpwdn482bx6rsmmpp32-libreoffice-6.2.6.2/lib/libreoffice/program/libvcllo.so
#24 0x00007f367f7762fe in Dialog::Execute() () from /nix/store/szpc8jc5zhihcvpwdn482bx6rsmmpp32-libreoffice-6.2.6.2/lib/libreoffice/program/libvcllo.so
#25 0x00007f3657bfe9d5 in SdModule::ExecuteNewDocument(SfxRequest const&) () from /nix/store/szpc8jc5zhihcvpwdn482bx6rsmmpp32-libreoffice-6.2.6.2/lib/libreoffice/program/../program/libsdlo.so
#26 0x00007f3657bff0a6 in SdModule::Execute(SfxRequest&) () from /nix/store/szpc8jc5zhihcvpwdn482bx6rsmmpp32-libreoffice-6.2.6.2/lib/libreoffice/program/../program/libsdlo.so
#27 0x00007f3681adf97c in SfxShell::ExecuteSlot(SfxRequest&, SfxInterface const*) () from /nix/store/szpc8jc5zhihcvpwdn482bx6rsmmpp32-libreoffice-6.2.6.2/lib/libreoffice/program/libsfxlo.so
#28 0x00007f3657d7b8e0 in SdUnoModule::dispatchWithNotification(com::sun::star::util::URL const&, com::sun::star::uno::Sequence<com::sun::star::beans::PropertyValue> const&, com::sun::star::uno::Reference<com::sun::star::frame::XDispatchResultListener> const&) () from /nix/store/szpc8jc5zhihcvpwdn482bx6rsmmpp32-libreoffice-6.2.6.2/lib/libreoffice/program/../program/libsdlo.so
#29 0x00007f367c439aab in framework::DispatchHelper::executeDispatch(com::sun::star::uno::Reference<com::sun::star::frame::XDispatch> const&, com::sun::star::util::URL const&, bool, com::sun::star::uno::Sequence<com::sun::star::beans::PropertyValue> const&) () from /nix/store/szpc8jc5zhihcvpwdn482bx6rsmmpp32-libreoffice-6.2.6.2/lib/libreoffice/program/libfwelo.so
#30 0x00007f367c43a068 in framework::DispatchHelper::executeDispatch(com::sun::star::uno::Reference<com::sun::star::frame::XDispatchProvider> const&, rtl::OUString const&, rtl::OUString const&, int, com::sun::star::uno::Sequence<com::sun::star::beans::PropertyValue> const&) () from /nix/store/szpc8jc5zhihcvpwdn482bx6rsmmpp32-libreoffice-6.2.6.2/lib/libreoffice/program/libfwelo.so
#31 0x00007f3681a4f38b in SfxApplication::OfaExec_Impl(SfxRequest&) () from /nix/store/szpc8jc5zhihcvpwdn482bx6rsmmpp32-libreoffice-6.2.6.2/lib/libreoffice/program/libsfxlo.so
#32 0x00007f3681adf97c in SfxShell::ExecuteSlot(SfxRequest&, SfxInterface const*) () from /nix/store/szpc8jc5zhihcvpwdn482bx6rsmmpp32-libreoffice-6.2.6.2/lib/libreoffice/program/libsfxlo.so
#33 0x00007f3681cbd152 in (anonymous namespace)::SfxFrameLoader_Impl::load(com::sun::star::uno::Sequence<com::sun::star::beans::PropertyValue> const&, com::sun::star::uno::Reference<com::sun::star::frame::XFrame> const&) () from /nix/store/szpc8jc5zhihcvpwdn482bx6rsmmpp32-libreoffice-6.2.6.2/lib/libreoffice/program/libsfxlo.so
#34 0x00007f3673e6ceda in framework::LoadEnv::impl_loadContent() () from /nix/store/szpc8jc5zhihcvpwdn482bx6rsmmpp32-libreoffice-6.2.6.2/lib/libreoffice/program/../program/libfwklo.so
#35 0x00007f3673e6df2c in framework::LoadEnv::startLoading() () from /nix/store/szpc8jc5zhihcvpwdn482bx6rsmmpp32-libreoffice-6.2.6.2/lib/libreoffice/program/../program/libfwklo.so
#36 0x00007f3673e0a9cc in framework::LoadDispatcher::impl_dispatch(com::sun::star::util::URL const&, com::sun::star::uno::Sequence<com::sun::star::beans::PropertyValue> const&, com::sun::star::uno::Reference<com::sun::star::frame::XDispatchResultListener> const&) () from /nix/store/szpc8jc5zhihcvpwdn482bx6rsmmpp32-libreoffice-6.2.6.2/lib/libreoffice/program/../program/libfwklo.so
#37 0x00007f3673e0aee9 in framework::LoadDispatcher::dispatchWithReturnValue(com::sun::star::util::URL const&, com::sun::star::uno::Sequence<com::sun::star::beans::PropertyValue> const&) () from /nix/store/szpc8jc5zhihcvpwdn482bx6rsmmpp32-libreoffice-6.2.6.2/lib/libreoffice/program/../program/libfwklo.so
#38 0x00007f36824d1015 in comphelper::SynchronousDispatch::dispatch(com::sun::star::uno::Reference<com::sun::star::uno::XInterface> const&, rtl::OUString const&, rtl::OUString const&, com::sun::star::uno::Sequence<com::sun::star::beans::PropertyValue> const&) () from /nix/store/szpc8jc5zhihcvpwdn482bx6rsmmpp32-libreoffice-6.2.6.2/lib/libreoffice/program/libcomphelper.so
#39 0x00007f36831e6560 in desktop::DispatchWatcher::executeDispatchRequests(std::vector<desktop::DispatchWatcher::DispatchRequest, std::allocator<desktop::DispatchWatcher::DispatchRequest> > const&, bool) () from /nix/store/szpc8jc5zhihcvpwdn482bx6rsmmpp32-libreoffice-6.2.6.2/lib/libreoffice/program/libsofficeapp.so
--Type <RET> for more, q to quit, c to continue without paging--
#40 0x00007f36831f1a93 in desktop::RequestHandler::ExecuteCmdLineRequests(desktop::ProcessDocumentsRequest&, bool) () from /nix/store/szpc8jc5zhihcvpwdn482bx6rsmmpp32-libreoffice-6.2.6.2/lib/libreoffice/program/libsofficeapp.so
#41 0x00007f36831cde6a in desktop::Desktop::OpenDefault() () from /nix/store/szpc8jc5zhihcvpwdn482bx6rsmmpp32-libreoffice-6.2.6.2/lib/libreoffice/program/libsofficeapp.so
#42 0x00007f36831d094d in desktop::Desktop::OpenClients() () from /nix/store/szpc8jc5zhihcvpwdn482bx6rsmmpp32-libreoffice-6.2.6.2/lib/libreoffice/program/libsofficeapp.so
#43 0x00007f36831d0fea in desktop::Desktop::OpenClients_Impl(void*) () from /nix/store/szpc8jc5zhihcvpwdn482bx6rsmmpp32-libreoffice-6.2.6.2/lib/libreoffice/program/libsofficeapp.so
#44 0x00007f367f811772 in ImplWindowFrameProc(vcl::Window*, SalEvent, void const*) () from /nix/store/szpc8jc5zhihcvpwdn482bx6rsmmpp32-libreoffice-6.2.6.2/lib/libreoffice/program/libvcllo.so
#45 0x00007f367fa51b2b in SalUserEventList::DispatchUserEvents(bool) () from /nix/store/szpc8jc5zhihcvpwdn482bx6rsmmpp32-libreoffice-6.2.6.2/lib/libreoffice/program/libvcllo.so
#46 0x00007f367a0be237 in call_userEventFn () from /nix/store/szpc8jc5zhihcvpwdn482bx6rsmmpp32-libreoffice-6.2.6.2/lib/libreoffice/program/libvclplug_gtk3lo.so
#47 0x00007f367b7acc1e in g_main_context_dispatch () from /nix/store/0p14cgi3z48ivf8a0zdjksrl3vqa4y2k-glib-2.62.4/lib/libglib-2.0.so.0
#48 0x00007f367b7acfd0 in g_main_context_iterate.isra () from /nix/store/0p14cgi3z48ivf8a0zdjksrl3vqa4y2k-glib-2.62.4/lib/libglib-2.0.so.0
#49 0x00007f367b7ad05f in g_main_context_iteration () from /nix/store/0p14cgi3z48ivf8a0zdjksrl3vqa4y2k-glib-2.62.4/lib/libglib-2.0.so.0
#50 0x00007f367a0bf4cc in GtkSalData::Yield(bool, bool) () from /nix/store/szpc8jc5zhihcvpwdn482bx6rsmmpp32-libreoffice-6.2.6.2/lib/libreoffice/program/libvclplug_gtk3lo.so
#51 0x00007f367fa7b9f2 in ImplYield(bool, bool) () from /nix/store/szpc8jc5zhihcvpwdn482bx6rsmmpp32-libreoffice-6.2.6.2/lib/libreoffice/program/libvcllo.so
#52 0x00007f367fa7d7a5 in Application::Execute() () from /nix/store/szpc8jc5zhihcvpwdn482bx6rsmmpp32-libreoffice-6.2.6.2/lib/libreoffice/program/libvcllo.so
#53 0x00007f36831d260c in desktop::Desktop::Main() () from /nix/store/szpc8jc5zhihcvpwdn482bx6rsmmpp32-libreoffice-6.2.6.2/lib/libreoffice/program/libsofficeapp.so
#54 0x00007f367fa83cd2 in ImplSVMain() () from /nix/store/szpc8jc5zhihcvpwdn482bx6rsmmpp32-libreoffice-6.2.6.2/lib/libreoffice/program/libvcllo.so
#55 0x00007f36831f7be3 in soffice_main () from /nix/store/szpc8jc5zhihcvpwdn482bx6rsmmpp32-libreoffice-6.2.6.2/lib/libreoffice/program/libsofficeapp.so
#56 0x000000000040106c in main ()
</pre>
