From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Don't let Qt require a minimum kernel of 3.17+ (even if we're building against headers satisfying that requirement)
Date: Wed, 16 May 2018 00:57:26 +0000
Message-ID: <40577.c389360805@nixpkgs.nixlore.dev>
In-Reply-To: <40577@nixpkgs.nixlore.dev>
References: <40577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40577#issuecomment-389360805
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If no libc wrapper is detected (not avail in our glibc, unsure what version adds it), but SYS_renameat2 is defined (new kernel headers), qt emits its own syscall wrapper and sets kernel version requirement (non-standard, glibc-only).  Handling `ENOSYS` instead might be better, but that's not really the point. The real problem is that our Qt is imposing a kernel requirement unexpectedly and significantly newer than we currently require.

I also found the logs a bit confusing at first, since they report that checks for these functions (`renameat2`, etc.) fail but don't mention they'll be invoking them as syscalls and whatnot.

I didn't track down where the version is set, would be curious how they manage to tie that into their build system.  (understanding this isn't important, just curious)
