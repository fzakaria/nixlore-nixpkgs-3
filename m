From: "DavidEGrayson" <DavidEGrayson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Make cross-compiling with the crossSystem argument work
Date: Sat, 24 Sep 2016 20:48:41 +0000
Message-ID: <18386.c249386784@nixpkgs.nixlore.dev>
In-Reply-To: <18386@nixpkgs.nixlore.dev>
References: <18386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18386#issuecomment-249386784
X-GitHub-Login: DavidEGrayson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So actually the `crossMingw` and `crossStageStatic` attributes outside of `crossAttrs` in the GCC 5 expression are _not_ dead code: they are needed when you are building a cross-compiler, and when you are building a cross-compiler, you not actually cross-compiling yet, in the sense that `crossAttrs` and `crossDrv` are not in play.

I am still working on fixing up this pull request as described above in my TODO list.
