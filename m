From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libEGL.so.1: undefined reference to `wl_proxy_*`
Date: Tue, 27 Sep 2016 19:13:46 +0000
Message-ID: <16779.c249967819@nixpkgs.nixlore.dev>
In-Reply-To: <16779@nixpkgs.nixlore.dev>
References: <16779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16779#issuecomment-249967819
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- IIRC the interface between lib*GL* and the kernel driver is not fixed/stable; it's those libs that have well-defined ABI and they should be exchanged along with the kernel module.
- Resurrection of old wayland does nothing _by itself_ (I originally didn't intend to push it).
- It's not just about wayland. There are more libraries that "get exchanged" by this, only we haven't hit any problem yet AFAIK.

I'm not even certain it's best for mesa to use its own libs &ndash; it would mean e.g. having multiple libc versions used within a single process &ndash; I don't know if that can break some lib's assumptions.
