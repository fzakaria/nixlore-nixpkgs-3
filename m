From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox Nightly 40.0.2 segmentation errors
Date: Fri, 21 Aug 2015 13:18:56 +0000
Message-ID: <9368.c133423597@nixpkgs.nixlore.dev>
In-Reply-To: <9368@nixpkgs.nixlore.dev>
References: <9368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9368#issuecomment-133423597
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nbp Our build has crash reporter disabled, so there is no `about:crashes` or `~/.mozilla/firefox/Crash Reports`. I guess we should enable it. I did get a core dump from `plugin-container`, which shows the following stack trace for the segfault:

```
Thread 1 (Thread 0x7f103708e700 (LWP 19044)):
#0  0x0000000000407db4 in mozalloc_abort(char const*) ()
#1  0x00007f10514f353d in NS_DebugBreak () from /nix/store/654i8iarya0cffb7z58y3szhn0111vki-firefox-with-plugins-40.0.2/lib/firefox-40.0.2/libxul.so
#2  0x00007f10516dfb11 in ?? () from /nix/store/654i8iarya0cffb7z58y3szhn0111vki-firefox-with-plugins-40.0.2/lib/firefox-40.0.2/libxul.so
#3  0x00007f10516dfb90 in ?? () from /nix/store/654i8iarya0cffb7z58y3szhn0111vki-firefox-with-plugins-40.0.2/lib/firefox-40.0.2/libxul.so
#4  0x00007f104a3bd8b6 in event_base_loop () from /nix/store/mqvgr7pjvc5jz0ryk448i8xds2xaia1g-libevent-2.0.22/lib/libevent-2.0.so.5
#5  0x00007f10516cc487 in ?? () from /nix/store/654i8iarya0cffb7z58y3szhn0111vki-firefox-with-plugins-40.0.2/lib/firefox-40.0.2/libxul.so
#6  0x00007f10516cdbdd in ?? () from /nix/store/654i8iarya0cffb7z58y3szhn0111vki-firefox-with-plugins-40.0.2/lib/firefox-40.0.2/libxul.so
#7  0x00007f10516d3f4d in ?? () from /nix/store/654i8iarya0cffb7z58y3szhn0111vki-firefox-with-plugins-40.0.2/lib/firefox-40.0.2/libxul.so
#8  0x00007f10516d201a in ?? () from /nix/store/654i8iarya0cffb7z58y3szhn0111vki-firefox-with-plugins-40.0.2/lib/firefox-40.0.2/libxul.so
#9  0x00007f105463b484 in start_thread () from /nix/store/q0m70q5wg21hxrixkp1xk4x95sfs2fln-glibc-2.21/lib/libpthread.so.0
#10 0x00007f104f6da04d in clone () from /nix/store/q0m70q5wg21hxrixkp1xk4x95sfs2fln-glibc-2.21/lib/libc.so.6
```
