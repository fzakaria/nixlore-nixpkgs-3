From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vivaldi-ffmpeg-codecs build fails
Date: Fri, 27 Apr 2018 12:40:46 +0000
Message-ID: <39590.c384958401@nixpkgs.nixlore.dev>
In-Reply-To: <39590@nixpkgs.nixlore.dev>
References: <39590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39590#issuecomment-384958401
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found that `xlocale.h` was removed in `glibc 2.26+`.
Here it is in the [changelog](https://sourceware.org/ml/libc-alpha/2017-08/msg00010.html):
> * The nonstandard header <xlocale.h> has been removed.  Most programs should
>   use <locale.h> instead.  If you have a specific need for the definition of
>   locale_t with no other declarations, please contact
>   libc-alpha@sourceware.org and explain.
>

Here was a fix for `libc++`: https://github.com/llvm-mirror/libcxx/commit/6e02e89f65ca1ca1d6ce30fbc557563164dd327e

And the helpful thread: https://www.linuxquestions.org/questions/slackware-14/no-luck-with-libc-on-current-xlocale-h-missing-4175612648/
