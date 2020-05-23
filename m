From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] binutils: 2.31.1 -> 2.34
Date: Sat, 23 May 2020 04:56:43 +0000
Message-ID: <86954.c632985576@nixpkgs.nixlore.dev>
In-Reply-To: <86954@nixpkgs.nixlore.dev>
References: <86954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86954#issuecomment-632985576
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`find_library("c")` is calling `ld -t -o /dev/null -lc` in [`_findLib_ld`][]. In current master, this returns only shared objects while on staging this is returning scripts and archives too. Python takes the first result that matches a simple filter and tries to use it as a shared object. The first returned item is now `libc.so`, instead of `libc.so.6`. `libc.so` is a plain-text script, so this fails and ultimately returns `None`. There was a change in binutils ([727a29b][]) that looks suspicious:

[`_findLib_ld`]: https://github.com/python/cpython/blob/af23f0d3cf19343512e6ca1fe1d46a5dbe425719/Lib/ctypes/util.py#L287-L307
[simple filter]: https://github.com/python/cpython/blob/af23f0d3cf19343512e6ca1fe1d46a5dbe425719/Lib/ctypes/util.py#L289
[727a29b]: https://sourceware.org/git/?p=binutils-gdb.git;a=commit;h=727a29badd95a68d08b86fec0b98702ce756c660
[`find_library`]: https://github.com/python/cpython/blob/af23f0d3cf19343512e6ca1fe1d46a5dbe425719/Lib/ctypes/util.py#L309-L312

> Report scripts and libraries searched for ld --trace

It seems like python's `_findLib_ld` doesn't handle this change. This probably isn't a widespread problem since it's a fallback method for [`find_library`][].

---

```
# recent unstable
$ nix-shell --pure -p hello --run 'ld -t -o /dev/null -lc'
/nix/store/a57856fs4m8ir6vlv14h3gq3sv9aq2lb-binutils-2.31.1/bin/ld: mode elf_x86_64
/nix/store/nwsn18fysga1n5s0bj4jp4wfwvlbx8b1-glibc-2.30/lib/libc.so.6
/nix/store/nwsn18fysga1n5s0bj4jp4wfwvlbx8b1-glibc-2.30/lib/ld-linux-x86-64.so.2
/nix/store/nwsn18fysga1n5s0bj4jp4wfwvlbx8b1-glibc-2.30/lib/ld-linux-x86-64.so.2
/nix/store/a57856fs4m8ir6vlv14h3gq3sv9aq2lb-binutils-2.31.1/bin/ld: warning: cannot find entry symbol _start; not setting start address
```

```
# current staging
$ nix-shell --pure -p hello --run 'ld -t -o /dev/null -lc'
/nix/store/j1l6ds4mhm97nqw965w9sg07i9fric4d-glibc-2.30/lib/libc.so
/nix/store/j1l6ds4mhm97nqw965w9sg07i9fric4d-glibc-2.30/lib/libc.so.6
/nix/store/j1l6ds4mhm97nqw965w9sg07i9fric4d-glibc-2.30/lib/libc_nonshared.a
/nix/store/j1l6ds4mhm97nqw965w9sg07i9fric4d-glibc-2.30/lib/ld-linux-x86-64.so.2
/nix/store/j1l6ds4mhm97nqw965w9sg07i9fric4d-glibc-2.30/lib/libc_nonshared.a
/nix/store/j1l6ds4mhm97nqw965w9sg07i9fric4d-glibc-2.30/lib/ld-linux-x86-64.so.2
/nix/store/j284mk8hdv9ccxfdlhcdk1lg2jml4fhk-binutils-2.34/bin/ld: warning: cannot find entry symbol _start; not setting start address
```
