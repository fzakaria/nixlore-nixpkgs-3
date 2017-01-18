From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability Roundup 18
Date: Wed, 18 Jan 2017 13:40:46 +0000
Message-ID: <21967.c273477610@nixpkgs.nixlore.dev>
In-Reply-To: <21967@nixpkgs.nixlore.dev>
References: <21967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21967#issuecomment-273477610
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our libX11 is not vulnerable.  According to [the Debian commit](https://anonscm.debian.org/cgit/pkg-xorg/lib/libx11.git/commit/?id=a2dc2a69d6b4a3706ea3b3ac1b05c250ae8c7be3) the problem was introduced [after 1.6.4 release](https://cgit.freedesktop.org/xorg/lib/libX11/log/) as an incorrect attempt to fix a memory leak.  So, our version may only leak memory. I'd personally wait for a release for this one.
