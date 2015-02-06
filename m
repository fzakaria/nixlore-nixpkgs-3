From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arduino: new package (2nd attempt)
Date: Fri, 06 Feb 2015 16:33:58 +0000
Message-ID: <6159.c73265556@nixpkgs.nixlore.dev>
In-Reply-To: <6159@nixpkgs.nixlore.dev>
References: <6159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6159#issuecomment-73265556
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pSub: Thanks for the heads up :-)

I was just wondering what to do about the libc thing. It seems to work without libc in $RPATH, at least on Linux, but I don't know about darwin (@vcunat thinks it may fail https://github.com/NixOS/nixpkgs/commit/ca982158bf33cef9398f86723d862da0603466da#commitcomment-9594707). One alternative to stdenv.glibc (linux specific) is using stdenv.cc.libc. But that's only available in master and not in release-14.12.

I might just merge this as is, and then we can improve things for non-linux afterwards. (May require different patches for master vs release-14.12 branches.)
