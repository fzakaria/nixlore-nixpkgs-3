From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP][DARWIN] libgsm: 1.0.13 -> 1.0.14 & improve cross platform support
Date: Wed, 08 Apr 2015 05:59:00 +0000
Message-ID: <7254.c90811134@nixpkgs.nixlore.dev>
In-Reply-To: <7254@nixpkgs.nixlore.dev>
References: <7254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7254#issuecomment-90811134
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@spwhitt 
I added the lib install directory.  It should install to $out/lib/libgsm.dylib now.

The cflags aren't directly recognized by gsm's broken Makefile when using `NIX_CFLAGS_COMPILE`, I changed around the sed hack to use it so that it is a little cleaner, unless you know of a cleaner way that works.
