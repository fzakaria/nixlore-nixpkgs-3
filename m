From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: srtp crashes chromium 46.0.2490.71 (latest unstable)
Date: Fri, 23 Oct 2015 09:20:54 +0000
Message-ID: <10555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10555
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sites like http://rabb.it and google hangouts crash the content process within chromium, it has also been mentioned on the irc channel
```
2015-10-23 06:00:09 < obadz> if anyone is using the latest nixos-unstable with chromium, would you mind going to https://hangouts.google.com/ , clicking "Video call" and confirming that you get an "Aw, snap!" shortly after?
```
```
[clever@amd-nixos:/tmp]$ /run/current-system/sw/bin/chromium --user-data-dir=/tmp/foo/
[17865:17865:1023/060609:ERROR:navigation_entry_screenshot_manager.cc(141)] Invalid entry with unique id: 9
libpng warning: iCCP: known incorrect sRGB profile
[1618:1618:1023/060901:ERROR:sandbox_linux.cc(338)] InitializeSandbox() called with multiple threads in process gpu-process
Received signal 6
#0 0x55ad6764857e base::debug::StackTrace::StackTrace()
#1 0x55ad67648908 base::debug::(anonymous namespace)::StackDumpSignalHandler()
#2 0x7fa3d3ba53e0 <unknown>
#3 0x7fa3d1c983e7 __GI_raise
#4 0x7fa3d1c997ea __GI_abort
#5 0x55ad6b9a5fae CRYPTO_sysrand
#6 0x55ad6b9a5ddb RAND_bytes
#7 0x55ad6b9a254b rand_source_get_octet_string
#8 0x55ad6b9a15ae stat_test_rand_source
#9 0x55ad6b9a17d7 stat_test_rand_source_with_repetition
#10 0x55ad6b9a0f4a crypto_kernel_init
#11 0x55ad6b99f179 srtp_init
#12 0x55ad6b937315 cricket::SrtpSession::Init()
#13 0x55ad6b937544 cricket::SrtpSession::SetKey()
#14 0x55ad6b93b5ec cricket::SrtpFilter::SetRtpParams()
#15 0x55ad6b986b34 cricket::BaseChannel::SetupDtlsSrtp()
#16 0x55ad6b98afa4 cricket::BaseChannel::ChannelWritable_w()
#17 0x55ad6bc140d0 cricket::TransportChannel::set_writable()
#18 0x55ad6bc140d0 cricket::TransportChannel::set_writable()
#19 0x55ad6bc04b98 cricket::DtlsTransportChannelWrapper::OnDtlsEvent()
#20 0x55ad6b76d7ef rtc::StreamAdapterInterface::OnEvent()
#21 0x55ad6b773cb7 rtc::NSSStreamAdapter::ContinueSSL()
#22 0x55ad6b774898 rtc::NSSStreamAdapter::OnEvent()
#23 0x55ad6bc04cda cricket::StreamInterfaceChannel::OnPacketReceived()
#24 0x55ad6bc072e5 cricket::DtlsTransportChannelWrapper::OnReadPacket()
#25 0x55ad6bc0b98c cricket::P2PTransportChannel::OnReadPacket()
#26 0x55ad6b716e59 cricket::Connection::OnReadPacket()
#27 0x55ad6a1710be content::(anonymous namespace)::IpcPacketSocket::OnDataReceived()
#28 0x55ad676b14e7 base::debug::TaskAnnotator::RunTask()
#29 0x55ad67665493 base::MessageLoop::RunTask()
#30 0x55ad676658f1 base::MessageLoop::DeferOrRunPendingTask()
#31 0x55ad676662fb base::MessageLoop::DoWork()
#32 0x55ad676687e9 base::MessagePumpDefault::Run()
#33 0x55ad6767a178 base::RunLoop::Run()
#34 0x55ad67664855 base::MessageLoop::Run()
#35 0x55ad67692881 base::Thread::ThreadMain()
#36 0x55ad6768f277 base::(anonymous namespace)::ThreadFunc()
#37 0x7fa3d3b9d484 start_thread
#38 0x7fa3d1d4c05d __clone
  r8: 000055ad6df5e0c0  r9: 0000000000000000 r10: 0000000000000008 r11: 0000000000000202
 r12: 00007fa3b86317c2 r13: 0000000000000032 r14: 000000000000045a r15: 0000000000000000
  di: 0000000000000001  si: 0000000000000026  bp: 00007fa3b8631790  bx: 0000000000000032
  dx: 0000000000000006  ax: 0000000000000000  cx: 00007fa3d1c983e7  sp: 00007fa3b8631558
  ip: 00007fa3d1c983e7 efl: 0000000000000202 cgf: 00bb000000000033 erf: 0000000000000000
 trp: 0000000000000000 msk: 0000000000000000 cr2: 0000000000000000
[end of stack trace]
[clever@amd-nixos:~]$ ls -l /run/current-system/sw/bin/chromium
lrwxrwxrwx 1 root nixbld 67 Dec 31  1969 /run/current-system/sw/bin/chromium -> /nix/store/04kb35qhb64wzzzr2b47nlj40vlwi3l3-chromium-46.0.2490.71/bin/chromium
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10555
