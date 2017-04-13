From: "DavidEGrayson" <DavidEGrayson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Various small crossDrv fixes
Date: Thu, 13 Apr 2017 16:35:11 +0000
Message-ID: <24871.c293953293@nixpkgs.nixlore.dev>
In-Reply-To: <24871@nixpkgs.nixlore.dev>
References: <24871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24871#issuecomment-293953293
X-GitHub-Login: DavidEGrayson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the coreutils package, I'm pretty sure you can simplify `stdenv.ccCross.libc or {} ? libiconv` to `stdenv.ccCross ? libc.libiconv`.

For kmod, I assume the reason you had to add the native xz to the front of the path was so you could hide the cross-built xz.  I am kind of surprised that cross-built inputs have their binaries added to the PATH.  Seems like you would almost never want that, and fixing the root of that problem in another pull request would be cool.

Overall, the pull request seems fine to me.

I'm not the best person to review this though, @Ericson2314 would be better.
