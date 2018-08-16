From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strace: 4.23 -> 4.24
Date: Thu, 16 Aug 2018 15:51:09 +0000
Message-ID: <45115.c413593507@nixpkgs.nixlore.dev>
In-Reply-To: <45115@nixpkgs.nixlore.dev>
References: <45115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45115#issuecomment-413593507
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some archs it might be significantly better to use libdw (elfutils) instead of libunwind. The mailing lists have some numbers IIRC, if you search for them. Haven't found information on what is preferred but I believe it uses libdw if both are provided (but that might not be significant).  Maybe that's the way to go on ELF-oriented platforms.  Anyone know?

As an aside it seems libiberty or so is needed for demangling, too.
