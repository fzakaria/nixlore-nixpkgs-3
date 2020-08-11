From: "bb010g" <bb010g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sublime3: open new link does not work
Date: Tue, 11 Aug 2020 05:29:02 +0000
Message-ID: <73077.c671734315@nixpkgs.nixlore.dev>
In-Reply-To: <73077@nixpkgs.nixlore.dev>
References: <73077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73077#issuecomment-671734315
X-GitHub-Login: bb010g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, double posting for ease of discovery after that long comment. `readelf -d /nix/store/bj075giskvll56sd241rvmbrny40fwzz-libredirect-0/lib/libredirect.so`:
```
Dynamic section at offset 0x3d60 contains 29 entries:
  Tag        Type                         Name/Value
 0x0000000000000001 (NEEDED)             Shared library: [libdl.so.2]
 0x0000000000000001 (NEEDED)             Shared library: [libc.so.6]
 0x000000000000001d (RUNPATH)            Library runpath: [/nix/store/7p1v1b6ys9fydg5kdqvr5mpr8svhwf4p-glibc-2.31/lib]
 0x000000000000000c (INIT)               0x1000
 0x000000000000000d (FINI)               0x228c
 0x0000000000000019 (INIT_ARRAY)         0x4d48
 0x000000000000001b (INIT_ARRAYSZ)       16 (bytes)
 0x000000000000001a (FINI_ARRAY)         0x4d58
 0x000000000000001c (FINI_ARRAYSZ)       8 (bytes)
 0x0000000000000004 (HASH)               0x200
 0x000000006ffffef5 (GNU_HASH)           0x2c0
 0x0000000000000005 (STRTAB)             0x5c0
 0x0000000000000006 (SYMTAB)             0x320
 0x000000000000000a (STRSZ)              571 (bytes)
 0x000000000000000b (SYMENT)             24 (bytes)
 0x0000000000000003 (PLTGOT)             0x4f70
 0x0000000000000002 (PLTRELSZ)           264 (bytes)
 0x0000000000000014 (PLTREL)             RELA
 0x0000000000000017 (JMPREL)             0x968
 0x0000000000000007 (RELA)               0x8a8
 0x0000000000000008 (RELASZ)             192 (bytes)
 0x0000000000000009 (RELAENT)            24 (bytes)
 0x000000000000001e (FLAGS)              BIND_NOW
 0x000000006ffffffb (FLAGS_1)            Flags: NOW
 0x000000006ffffffe (VERNEED)            0x838
 0x000000006fffffff (VERNEEDNUM)         2
 0x000000006ffffff0 (VERSYM)             0x7fc
 0x000000006ffffff9 (RELACOUNT)          4
 0x0000000000000000 (NULL)               0x0
```
Of importance is the RUNPATH, I believe. It's directly referencing `/nix/store/7p1v1b6ys9fydg5kdqvr5mpr8svhwf4p-glibc-2.31/lib`, and for `libc.so.6` & `libdl.so.2` to boot. Git directly references `/nix/store/xg6ilb9g9zhi2zg1dpi4zcp288rhnvns-glibc-2.30/lib`, but only with `NEEDED` entries including `libc.so.6` but *not* `libdl.so.2`, which makes me think glibc's `dlsym(3)` is preferring `libdl.so.2` in *just this case*.

I have no idea how we'd get around this, and it's getting late here, but this is the first concept I actually feel confident on.

EDIT: Realized I missed looking at Sublime Merge's dynamic information, so:

`readelf -d /nix/store/9a67fh1alv0xr15fzm26lq7g63ivbxcw-sublime-merge-bin-2020/.sublime_merge-wrapped`
```
Dynamic section at offset 0x846b00 contains 35 entries:
  Tag        Type                         Name/Value
 0x000000000000001d (RUNPATH)            Library runpath: [/nix/store/9l9xf027b896chvnbimm26g31pgkpvxx-libX11-1.6.8/lib:/nix/store/50cjdvl7s00fxfn3kba34bi8nr0ziz38-glib-2.64.4/lib:/nix/store/2j0gwa4wrjah1mvj34xsz8n409n8y8ia-gtk+3-3.24.21/lib:/nix/store/rvw605hhix27ri5b9xwwyyibnr5fgbkn-cairo-1.16.0/lib:/nix/store/xhphii2b9xwb6gviqpmn4ycapzd964dz-pango-1.44.7/lib:/nix/store/acpkm0aczyhl0j3lggpn7s4a58cx9956-libGL-1.3.1/lib:/nix/store/rnx85wkx3fdrwmj5x1s4h31jqr50l8s1-gcc-9.3.0-lib/lib64]
 0x0000000000000001 (NEEDED)             Shared library: [librt.so.1]
 0x0000000000000001 (NEEDED)             Shared library: [libdl.so.2]
 0x0000000000000001 (NEEDED)             Shared library: [libgobject-2.0.so.0]
 0x0000000000000001 (NEEDED)             Shared library: [libglib-2.0.so.0]
 0x0000000000000001 (NEEDED)             Shared library: [libGL.so.1]
 0x0000000000000001 (NEEDED)             Shared library: [libX11.so.6]
 0x0000000000000001 (NEEDED)             Shared library: [libm.so.6]
 0x0000000000000001 (NEEDED)             Shared library: [libpthread.so.0]
 0x0000000000000001 (NEEDED)             Shared library: [libc.so.6]
 0x0000000000000001 (NEEDED)             Shared library: [ld-linux-x86-64.so.2]
```
Of note is that RUNPATH does not contain a `/nix/store/*-glibc-*/lib`, and in NEEDED entries:
* `librt.so.1`: Also required by Git; under `glibc`.
* `libdl.so.2`: Also required by libredirect; under `glibc`.
* `libc.so.6`: Also required by Git & libredirect; under `glibc`.

The RUNPATH also provides a path for `gcc`, which doesn't cover anything here in NEEDED directly, but does cover Git's NEEDED for `libgcc_s.so.1`, which Git does not provide anything in RUNPATH for.
