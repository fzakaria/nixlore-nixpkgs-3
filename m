From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 20.03 - Chromium crashes with `Received signal 7 BUS_ADRERR 7fb0212cf000` and something about fonts
Date: Mon, 04 May 2020 02:08:17 +0000
Message-ID: <86703.c623227389@nixpkgs.nixlore.dev>
In-Reply-To: <86703@nixpkgs.nixlore.dev>
References: <86703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86703#issuecomment-623227389
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Installing the 20.03 version of Chrome:
```
»» ~/Projects/nixpkgs-overlay
 ♜ chromium --version                                                                    (20.03) pts/1 12:06:09
Chromium 81.0.4044.122 
»» ~/Projects/nixpkgs-overlay
 ♖ chromium                                                                              (20.03) pts/1 12:06:37
Fontconfig warning: "/etc/fonts/fonts.conf", line 86: unknown element "blank"
[23350:23350:0504/120638.922684:ERROR:browser_switcher_service.cc(238)] XXX Init()
[23389:23398:0504/120646.174767:ERROR:ssl_client_socket_impl.cc(941)] handshake failed; returned -1, SSL error code 1, net_error -200
[23389:23398:0504/120646.193634:ERROR:ssl_client_socket_impl.cc(941)] handshake failed; returned -1, SSL error code 1, net_error -200
[23389:23398:0504/120646.195353:ERROR:ssl_client_socket_impl.cc(941)] handshake failed; returned -1, SSL error code 1, net_error -200
Received signal 7 BUS_ADRERR 7fae2f738000
#0 0x5565200f83a9 base::debug::CollectStackTrace()
#1 0x556520062ab3 base::debug::StackTrace::StackTrace()
#2 0x5565200f7f11 base::debug::(anonymous namespace)::StackDumpSignalHandler()
#3 0x7fae4846bf70 (/nix/store/6m2k8kx8h216jlx9dg3lp4m90bz05yck-glibc-2.30/lib/libpthread-2.30.so+0x12f6f)
#4 0x5565213f5488 btreeInitPage
#5 0x55652141897f getAndInitPage
#6 0x556521410e72 sqlite3BtreeNext
#7 0x55652141a7e3 btreeNext
#8 0x556521401b03 sqlite3VdbeExec
#9 0x5565213dd86e chrome_sqlite3_step
#10 0x5565213cf0b4 sql::Statement::StepInternal()
#11 0x5565213cf169 sql::Statement::Step()
#12 0x5565219f9961 history::ThumbnailDatabase::FindFirstPageURLForHost()
#13 0x5565219e4d8d history::HistoryBackend::GetFaviconsFromDB()
#14 0x5565219e4b48 history::HistoryBackend::GetFaviconsForURL()
#15 0x5565219c4639 base::internal::Invoker<>::RunOnce()
#16 0x5565219c43d6 base::internal::ReturnAsParamAdapter<>()
#17 0x5565219c4497 base::internal::Invoker<>::RunOnce()
#18 0x5565200b01e3 base::CancelableTaskTracker::RunIfNotCanceled()
#19 0x5565200b0c8e base::internal::Invoker<>::RunOnce()
#20 0x5565200c7b73 base::(anonymous namespace)::PostTaskAndReplyRelay::RunTaskAndPostReply()
#21 0x5565200c7d79 base::internal::Invoker<>::RunOnce()
#22 0x5565200b15bb base::TaskAnnotator::RunTask()
#23 0x556520129fa2 base::internal::TaskTracker::RunBlockShutdown()
#24 0x556520129a19 base::internal::TaskTracker::RunTask()
#25 0x55652010960c base::internal::TaskTrackerPosix::RunTask()
#26 0x55652012950d base::internal::TaskTracker::RunAndPopNextTask()
#27 0x55652012eedb base::internal::WorkerThread::RunWorker()
#28 0x55652012ed14 base::internal::WorkerThread::RunPooledWorker()
#29 0x556520109e4e base::(anonymous namespace)::ThreadFunc()
#30 0x7fae48460edd start_thread
#31 0x7fae46c35a4f __GI___clone
  r8: 0000000000000000  r9: 000015eda2140bd0 r10: 000015eda1c4e000 r11: 0000000000000001
 r12: 000015eda1c4e090 r13: 0000000000000e99 r14: 0000000000000000 r15: 000015eda1c4e118
  di: 000015eda213fc78  si: 0000000000000e99  bp: 00007fae305f2930  bx: 000015eda2140bd0
  dx: 0000000000000000  ax: 000015eda213fc78  cx: 00007fae2f738000  sp: 00007fae305f2910
  ip: 00005565213f5488 efl: 0000000000010202 cgf: 002b000000000033 erf: 0000000000000004
 trp: 000000000000000e msk: 0000000000000000 cr2: 00007fae2f738000
[end of stack trace]
Calling _exit(1). Core file will not be generated.
```
