From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 20.03 - Chromium crashes with `Received signal 7 BUS_ADRERR 7fb0212cf000` and something about fonts
Date: Mon, 04 May 2020 01:58:59 +0000
Message-ID: <86703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86703
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

When running `chromium` in NixOS `ab3adfe1c769c22b6629e59ea0ef88ec8ee4563f` (20.03 nixpkgs-channels), I get this error:
```
Fontconfig warning: "/etc/fonts/fonts.conf", line 86: unknown element "blank"
[4919:4924:0504/114631.387836:ERROR:ssl_client_socket_impl.cc(935)] handshake failed; returned -1, SSL error code 1, net_error -200
[4919:4924:0504/114631.388300:ERROR:ssl_client_socket_impl.cc(935)] handshake failed; returned -1, SSL error code 1, net_error -200
[4919:4924:0504/114631.388333:ERROR:ssl_client_socket_impl.cc(935)] handshake failed; returned -1, SSL error code 1, net_error -200
[4774:5339:0504/114656.207833:ERROR:object_proxy.cc(632)] Failed to call method: org.freedesktop.DBus.Properties.Get: object_path= /org/freedesktop/UPower: org.freedesktop.DBus.Error.TimedOut: Failed to activate service 'org.freedesktop.UPower': timed out (service_start_timeout=25000ms)
[4919:4924:0504/114710.990855:ERROR:ssl_client_socket_impl.cc(935)] handshake failed; returned -1, SSL error code 1, net_error -200
Received signal 7 BUS_ADRERR 7fb0212cf000
#0 0x55e4bc37c189 base::debug::CollectStackTrace()
#1 0x55e4bc2e7323 base::debug::StackTrace::StackTrace()
#2 0x55e4bc37bd31 base::debug::(anonymous namespace)::StackDumpSignalHandler()
#3 0x7fb03c12a860 <unknown>
#4 0x55e4bd4cd828 btreeInitPage
#5 0x55e4bd4f36e1 getAndInitPage
#6 0x55e4bd4ebb92 sqlite3BtreeNext
#7 0x55e4bd4f5323 btreeNext
#8 0x55e4bd4db080 sqlite3VdbeExec
#9 0x55e4bd4b4d1e [4995:1:0504/114751.590276:ERROR:child_process_sandbox_support_impl_linux.cc(79)] FontService unique font name matching request did not receive a response.
[4995:1:0504/114751.590513:ERROR:child_process_sandbox_support_impl_linux.cc(79)] FontService unique font name matching request did not receive a response.
chrome_sqlite3_step
#10 0x55e4bd4a8e73 sql::Statement::StepInternal()
#11 0x55e4bd4a8f19 sql::Statement::Step()
#12 0x55e4bdcdf8a1 history::ThumbnailDatabase::FindFirstPageURLForHost()
#13 0x55e4bdccbe72 history::HistoryBackend::GetFaviconsFromDB()
#14 0x55e4bdccbc8a history::HistoryBackend::GetFaviconsForURL()
#15 0x55e4bdcade69 base::internal::Invoker<>::RunOnce()
#16 0x55e4bdcadc06 base::internal::ReturnAsParamAdapter<>()
#17 0x55e4bdcadcc7 base::internal::Invoker<>::RunOnce()
#18 0x55e4bc336600 base::CancelableTaskTracker::RunIfNotCanceled()
#19 0x55e4bc336eba base::internal::Invoker<>::RunOnce()
#20 0x55e4bc34d273 base::(anonymous namespace)::PostTaskAndReplyRelay::RunTaskAndPostReply()
#21 0x55e4bc34d479 base::internal::Invoker<>::RunOnce()
#22 0x55e4bc3377af base::TaskAnnotator::RunTask()
#23 0x55e4bc3469ba base::sequence_manager::internal::ThreadControllerWithMessagePumpImpl::DoWorkImpl()
#24 0x55e4bc346778 base::sequence_manager::internal::ThreadControllerWithMessagePumpImpl::DoSomeWork()
#25 0x55e4bc2fe91a base::MessagePumpDefault::Run()
#26 0x55e4bc3471c9 base::sequence_manager::internal::ThreadControllerWithMessagePumpImpl::Run()
#27 0x55e4bc31e097 base::RunLoop::Run()
#28 0x55e4bc34f38f base::Thread::ThreadMain()
#29 0x55e4bc38c27e base::(anonymous namespace)::ThreadFunc()
#30 0x7fb03c11fef7 start_thread
#31 0x7fb03a6c81ff __GI___clone
  r8: 0000000000000000  r9: 000035000f9658c0 r10: 6c72756563697672 r11: 0000000000000de4
 r12: 00003500117f6950 r13: 0000000000000e99 r14: 0000000000000000 r15: 00003500117f69d8
  di: 000035000f655ba8  si: 000000000074c000  bp: 00007fb0233a1b30  bx: 000035000f9658c0
  dx: 0000000000000000  ax: 000035000f655ba8  cx: 00007fb0212cf000  sp: 00007fb0233a1b10
  ip: 000055e4bd4cd828 efl: 0000000000010202 cgf: 002b000000000033 erf: 0000000000000004
 trp: 000000000000000e msk: 0000000000000000 cr2: 00007fb0212cf000
[end of stack trace]
Calling _exit(1). Core file will not be generated.
```
Currently having to use Firefox instead to post this bug report.

**To Reproduce**

Using this revision:
```
let rev = "ab3adfe1c769c22b6629e59ea0ef88ec8ee4563f"; in
fetchTarball "https://github.com/NixOS/nixpkgs-channels/archive/${rev}.tar.gz"
```
Launching chromium. I also have this has my font configuration:
```
    fonts = {
      enableFontDir = true;
      enableDefaultFonts = true;
      enableGhostscriptFonts = true;
    };
```
And user-profile installed fonts:
```
          fonts = buildEnv {
            name = "env-fonts";
            meta.priority = 10;
            paths = [
              fira
              fira-mono
              fira-code
              corefonts
            ];
          };
```
**Metadata**

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.118, Formbay ML 2 A, noversion`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(root): `""`
 - nixpkgs: `/etc/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86703
