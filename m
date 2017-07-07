From: "jameysharp" <jameysharp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdeinit5: crash
Date: Fri, 07 Jul 2017 21:23:19 +0000
Message-ID: <27211.c313796493@nixpkgs.nixlore.dev>
In-Reply-To: <27211@nixpkgs.nixlore.dev>
References: <27211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27211#issuecomment-313796493
X-GitHub-Login: jameysharp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's suspicious that the stack trace includes a call to `exit()` in the middle, and deeper in the stack there are KDE and Qt destructors running. (When I was still maintainer for XCB, I observed that this was a common failure mode in C++ X applications.) After some web searching for the combination of `exit` and the `QXcbConnection::processXcbEvents` function which called it, I suspect this bug is the proximate cause: https://bugreports.qt.io/browse/QTBUG-59341

However, that suggests that the eventual segfault followed from some error in the connection to the X server. It would be nice to verify that `kdeinit5` printed the "`The X11 connection broke (error %d). Did the X11 server die?`" message before exiting, if you can get that output.

So although there is a bug in Qt since it shouldn't segfault, the root cause here is probably some problem with the X server crashing. I'd normally suggest checking your `Xorg.0.log`, but I'm too new at using NixOS to know where you'd find that. Hmm, checking on my system, I guess the log output is not written to a file, but is available by running `journalctl`; search for `X.Org`.
