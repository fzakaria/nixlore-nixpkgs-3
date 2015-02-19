From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC on MacOSX Yosemite can't include <math.h> because it lives in /usr/include, which isn't searched
Date: Thu, 19 Feb 2015 04:13:47 +0000
Message-ID: <6390.c74996765@nixpkgs.nixlore.dev>
In-Reply-To: <6390@nixpkgs.nixlore.dev>
References: <6390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6390#issuecomment-74996765
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But if it's calling clang-wrapper, clang-wrapper should take care of passing in the appropriate libSystem. The issue, I think, is that the (impure) darwin stdenv doesn't use the "official" libc-passing mechanism of the `cc-wrapper`, instead going for `NIX_CFLAGS_COMPILE` as a prehook in the stdenv. If someone wants to lift the proper `libc` passing from pure-darwin into master, I'd expect that to fix it.
