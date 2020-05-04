From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tor-browser crashes opening about:support and shows "Gah! tab crashed" (nixos-20.03)
Date: Mon, 04 May 2020 20:10:14 +0000
Message-ID: <86356.c623679549@nixpkgs.nixlore.dev>
In-Reply-To: <86356@nixpkgs.nixlore.dev>
References: <86356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86356#issuecomment-623679549
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's simply because the firefox jemalloc is incompatible with the hardened allocator.  firefox has to be built with `--disable-jemalloc` for that to work.  I wonder why this appears to have worked before; maybe the tbb build has changed.

Relevant mailing list thread here (fair warning: it turns into a not-so-productive exchange after a few messages): https://lists.torproject.org/pipermail/tor-dev/2019-August/013982.html
