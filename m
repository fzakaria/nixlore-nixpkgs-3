From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos.tests.installer.simpleUefiSystemdBoot.x86_64-linux is broken
Date: Sat, 08 Feb 2020 19:51:07 +0000
Message-ID: <79304.c583770629@nixpkgs.nixlore.dev>
In-Reply-To: <79304@nixpkgs.nixlore.dev>
References: <79304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79304#issuecomment-583770629
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Careful (manual) bisect lead me to a surprising result:
> first bad commit: [af808bd826c54b13a39e6538d7b5b655de0f3ae3] linux config: add support for xdp sockets and ebpf jit

I'll try a few more experiments now.

_Many my steps failed for other reasons (e.g. libselinux not building), so I suspect that's where you were led astray.  I did 2-3 attempts on every step to be surer, but I found no non-determinism on_ my _machine._
