From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: enable vaapi/hw-accel
Date: Mon, 18 Mar 2019 23:36:19 +0000
Message-ID: <57837.c474141961@nixpkgs.nixlore.dev>
In-Reply-To: <57837@nixpkgs.nixlore.dev>
References: <57837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57837#issuecomment-474141961
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting a crash to desktop whenever I click on any of the links on [this site](https://x265.com/hevc-video-files/). The same does not happen with unstable.
Stacktrace
<pre>`
Received signal 11 SEGV_MAPERR 000000000000
#0 0x563d78285593 base::debug::(anonymous namespace)::StackDumpSignalHandler()
#1 0x7fd706e29860 <unknown>
#2 0x7fd7054149fd __memmove_avx_unaligned_erms
#3 0x7fd7066226c5 png_combine_row
#4 0x7fd70661268b png_push_process_row
#5 0x7fd706612b3c png_process_IDAT_data
#6 0x7fd706612d45 png_push_read_IDAT
#7 0x7fd706612feb png_process_data
#8 0x7fd6d75193d2 <unknown>
#9 0x7fd7058aab7b gdk_pixbuf_loader_load_module
#10 0x7fd7058ab505 gdk_pixbuf_loader_close
#11 0x7fd7058a6d3b load_from_stream
#12 0x7fd7058a855c gdk_pixbuf_new_from_stream
#13 0x7fd705bcda24 icon_info_ensure_scale_and_pixbuf
#14 0x7fd705bd0c28 gtk_icon_info_load_icon
#15 0x563d7aa73b71 libgtkui::GtkUi::GetIconForContentType()
#16 0x563d78086a0c IconLoader::ReadIcon()
#17 0x563d78285fb3 base::debug::TaskAnnotator::RunTask()
#18 0x563d782abe3e base::MessageLoopImpl::RunTask()
#19 0x563d782ac402 base::MessageLoopImpl::DoWork()
#20 0x563d782b937f base::(anonymous namespace)::WorkSourceDispatch()
#21 0x7fd706afb11f g_main_context_dispatch
#22 0x7fd706afb3d0 g_main_context_iterate.isra.26
#23 0x7fd706afb5ac g_main_context_iteration
#24 0x563d782ad122 base::MessagePumpGlib::Run()
#25 0x563d782d9309 base::RunLoop::Run()
#26 0x563d77ffb8d7 ChromeBrowserMainParts::MainMessageLoopRun()
#27 0x563d7687d724 content::BrowserMainLoop::RunMainMessageLoopParts()
#28 0x563d7687f9a2 content::BrowserMainRunnerImpl::Run()
#29 0x563d7687a2ce content::BrowserMain()
#30 0x563d77dfd50a content::ContentMainRunnerImpl::RunServiceManager()
#31 0x563d77dfd186 content::ContentMainRunnerImpl::Run()
#32 0x563d77e34828 service_manager::Main()
#33 0x563d77dfb4d1 content::ContentMain()
#34 0x563d759303e3 ChromeMain
#35 0x7fd7052e4b8e __libc_start_main
#36 0x563d7593027a _start
  r8: 0000000000000004  r9: 0000000000000010 r10: 0000000000000000 r11: 00002063c3a3911f
 r12: 0000000000000000 r13: 0000000000000001 r14: 00002063c2f7e150 r15: 00007fffc981a1e8
  di: 0000000000000000  si: 00002063c3a39120  bp: 0000000000000000  bx: 0000000000000000
  dx: 0000000000000040  ax: 0000000000000000  cx: 0000000000000040  sp: 00007fffc9809e78
  ip: 00007fd7054149fd efl: 0000000000010246 cgf: 002b000000000033 erf: 0000000000000006
 trp: 000000000000000e msk: 0000000000000000 cr2: 0000000000000000
[end of stack trace]
Calling _exit(1). Core file will not be generated.
`</pre>
