From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] binutils: 2.31.1 -> 2.34
Date: Sat, 23 May 2020 07:11:27 +0000
Message-ID: <86954.c632999151@nixpkgs.nixlore.dev>
In-Reply-To: <86954@nixpkgs.nixlore.dev>
References: <86954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86954#issuecomment-632999151
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for investigating @thefloweringash . I did not realize `libc.so` was a text file. So, in my test I forgot to set `nixpkgs=.`, sigh. Indeed, it will return `None` as expected to be the problem.

Using `_findLib_ld` is actually the only method we use for finding libraries, considering the other methods (ldconfig, gcc) have been patched out.

To me this seems now like an upstream Python/binutils issue. Either we can try and fix the regex ourselves, or we need to revert the binutils update and try yet again later.

Created the following upstream Python issue https://bugs.python.org/issue40739.
