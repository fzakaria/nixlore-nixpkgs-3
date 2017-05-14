From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python 3.6 depends on ld at run-time
Date: Sun, 14 May 2017 17:44:05 +0000
Message-ID: <25763.c301328026@nixpkgs.nixlore.dev>
In-Reply-To: <25763@nixpkgs.nixlore.dev>
References: <25763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25763#issuecomment-301328026
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> will actually be close enough.

@7c6f434c That seems to simply resolve symlinks, which is not enough:

Have a look into what the contents of `libc.so` are:

```
# cat /nix/store/vn6fkjnfps37wa82ri4mwszwvnnan6sk-glibc-2.25/lib/libc.so
/* GNU ld script
   Use the shared library, but some functions are only in
   the static library, so try that secondarily.  */
OUTPUT_FORMAT(elf64-x86-64)
GROUP ( /nix/store/vn6fkjnfps37wa82ri4mwszwvnnan6sk-glibc-2.25/lib/libc.so.6 /nix/store/vn6fkjnfps37wa82ri4mwszwvnnan6sk-glibc-2.25/lib/libc_nonshared.a  AS_NEEDED ( /nix/store/vn6fkjnfps37wa82ri4mwszwvnnan6sk-glibc-2.25/lib/ld-linux-x86-64.so.2 ) )
```

It's a text file! (A linker script.) Loading this with `CDLL` will fail, it only loads real `.so` ELF files.

This is why I'd shy away from replacing upstream logic with "simpler solutions" in NixOS: If it was that simple, upstream could do the simple way themselves.
