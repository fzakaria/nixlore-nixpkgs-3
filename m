From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/60] glibc: 2.27 -> 2.30 WIP
Date: Sun, 18 Aug 2019 12:25:08 +0000
Message-ID: <66528.c522317576@nixpkgs.nixlore.dev>
In-Reply-To: <66528@nixpkgs.nixlore.dev>
References: <66528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66528#issuecomment-522317576
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

-
  > can someone please point me to latest bootstrap files for i686 and x86_64 on tarballs.nixos.org so I can remove my private mirror from `pkgs/stdenv/linux/bootstrap-files/*` ?

  We're surely using the latest uploaded version already.  This upload process is manual.

- 2.30 was released a couple weeks ago, so I'd probably avoid putting that into 19.09 (to be forked from nixpkgs master in 2-3 weeks).  One option might be to go with 2.29 (e.g. + stable patches) for now, which would also avoid the need to update the bootstrap tools at this point (I think).  ~But I don't expect we can catch that anyway, given the IDN issue below.~

#### [IDN](https://en.wikipedia.org/wiki/Internationalized_domain_name)

This DNS stuff is actually why I got stuck with 2.28 update and didn't finish it.  As the PR is now, executables where `dlopen()` can't find libidn2 regress (since 2.27) when processing non-ASCII domain names by the standard libc calls like `getaddrinfo()`.  I believe most people would be unaffected, but in some countries IDN names are very common (correlated with not using latin-based alphabet in their main languages).

  My *plan* from about a year ago :-) was... to always link libidn2 when linking libc.  The added closure (wrt. glibc) isn't too huge (<2 MB) and the libraries are already present in closures of most systems anyway.  ~The technical approach was to modify the `libc.so` linker script by adding libidn2.  Of course, that would create a cycle, so the plan was to complicate bootstrapping a bit where the final glibc package would be a thin wrapper just extending this linker script.~  EDIT: thinking about it now, we might have a problem with the fixup step that removes "unneeded" libs automatically.

  Now... the question is whether this dance is worth fixing this regression, or perhaps if you can suggest some better way of fixing it.
