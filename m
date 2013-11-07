From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] grsecurity improvements
Date: Thu, 07 Nov 2013 11:53:46 +0000
Message-ID: <1187.c27956681@nixpkgs.nixlore.dev>
In-Reply-To: <1187@nixpkgs.nixlore.dev>
References: <1187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1187#issuecomment-27956681
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patches I wrote just disable the PAX_MPROTECT feature for the firefox, firefox's pluginwrapper and chromium binaries (you can see what PAX_MPROTECT does here: http://pax.grsecurity.net/docs/mprotect.txt , but basically, it prevents code execution in a variety of situations).

We need to disable this feature for these binaries when running grsecurity kernels, otherwise the kernel will kill these processes when they are starting up, as these binaries do JIT code execution as part of their normal operation (Java will also need this, BTW, but I haven't had time to do it yet).

We disable the feature by running "paxctl -c -m" on the binary, which converts an ELF section into a format expected by PaX (I don't know the exact details) and then disables the PAX_MPROTECT flag. This is what Gentoo hardened does as well, BTW.

However, paxctl is only ran when nixpkgs.config.grsecurity is true, so on non-grsecurity enabled systems (i.e. by default) my patch doesn't change anything in Firefox and Chromium compilation.

The only noteworthy but minor exception is that in Chromium, now we explicitely compile mksnapshot before compiling chrome, instead of compiling it implicitely, but this shouldn't have any effect in the result.
