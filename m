From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc 2.27 -> 2.27+fixes, 2.28?
Date: Sat, 24 Nov 2018 12:17:35 +0000
Message-ID: <46890.c441363929@nixpkgs.nixlore.dev>
In-Reply-To: <46890@nixpkgs.nixlore.dev>
References: <46890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46890#issuecomment-441363929
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> how would the programs linked against glibc locate the library?

I have some ideas, involving `libc.so` being an ld script (it is already) and thus always adding the required libraries when linking with libc.  I'm not sure when I can manage to make that fully work, as (stdenv) bootstrapping complicates this.
