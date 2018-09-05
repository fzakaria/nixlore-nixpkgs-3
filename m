From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin stdenv bloat
Date: Wed, 05 Sep 2018 14:47:06 +0000
Message-ID: <9655.c418758578@nixpkgs.nixlore.dev>
In-Reply-To: <9655@nixpkgs.nixlore.dev>
References: <9655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9655#issuecomment-418758578
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think a big part of it is that `clang` (and probably LLVM), as best as I understand it, statically links (at least doesn't dynamically link to libclang) all its binaries:

```
$ du -sh /nix/store/wbr183a4p1mip7k9wrdv089qw07jnh4n-clang-5.0.2/bin/* | sort -h
0	/nix/store/wbr183a4p1mip7k9wrdv089qw07jnh4n-clang-5.0.2/bin/clang
0	/nix/store/wbr183a4p1mip7k9wrdv089qw07jnh4n-clang-5.0.2/bin/clang++
0	/nix/store/wbr183a4p1mip7k9wrdv089qw07jnh4n-clang-5.0.2/bin/clang-cl
0	/nix/store/wbr183a4p1mip7k9wrdv089qw07jnh4n-clang-5.0.2/bin/clang-cpp
0	/nix/store/wbr183a4p1mip7k9wrdv089qw07jnh4n-clang-5.0.2/bin/cpp
56K	/nix/store/wbr183a4p1mip7k9wrdv089qw07jnh4n-clang-5.0.2/bin/scan-build
1.9M	/nix/store/wbr183a4p1mip7k9wrdv089qw07jnh4n-clang-5.0.2/bin/clang-apply-replacements
2.0M	/nix/store/wbr183a4p1mip7k9wrdv089qw07jnh4n-clang-5.0.2/bin/clang-format
2.8M	/nix/store/wbr183a4p1mip7k9wrdv089qw07jnh4n-clang-5.0.2/bin/clang-offload-bundler
18M	/nix/store/wbr183a4p1mip7k9wrdv089qw07jnh4n-clang-5.0.2/bin/clang-include-fixer
18M	/nix/store/wbr183a4p1mip7k9wrdv089qw07jnh4n-clang-5.0.2/bin/clang-rename
18M	/nix/store/wbr183a4p1mip7k9wrdv089qw07jnh4n-clang-5.0.2/bin/clang-reorder-fields
18M	/nix/store/wbr183a4p1mip7k9wrdv089qw07jnh4n-clang-5.0.2/bin/clangd
18M	/nix/store/wbr183a4p1mip7k9wrdv089qw07jnh4n-clang-5.0.2/bin/find-all-symbols
18M	/nix/store/wbr183a4p1mip7k9wrdv089qw07jnh4n-clang-5.0.2/bin/modularize
19M	/nix/store/wbr183a4p1mip7k9wrdv089qw07jnh4n-clang-5.0.2/bin/clang-change-namespace
20M	/nix/store/wbr183a4p1mip7k9wrdv089qw07jnh4n-clang-5.0.2/bin/clang-query
21M	/nix/store/wbr183a4p1mip7k9wrdv089qw07jnh4n-clang-5.0.2/bin/clang-import-test
25M	/nix/store/wbr183a4p1mip7k9wrdv089qw07jnh4n-clang-5.0.2/bin/clang-tidy
56M	/nix/store/wbr183a4p1mip7k9wrdv089qw07jnh4n-clang-5.0.2/bin/clang-check
71M	/nix/store/wbr183a4p1mip7k9wrdv089qw07jnh4n-clang-5.0.2/bin/clang-5.0

$ otool -L /nix/store/wbr183a4p1mip7k9wrdv089qw07jnh4n-clang-5.0.2/bin/clang-5.0
/nix/store/wbr183a4p1mip7k9wrdv089qw07jnh4n-clang-5.0.2/bin/clang-5.0:
	/nix/store/da06jygxfr71v2x308c130awmawsp1zh-ncurses-6.1/lib/libncursesw.6.dylib (compatibility version 6.0.0, current version 6.0.0)
	/nix/store/2vv68rv8p3kxzvy4kv3r5snl96wzi0r0-zlib-1.2.11/lib/libz.dylib (compatibility version 1.0.0, current version 1.2.11)
	/nix/store/iricrrlps2jilc13a4ry5b6q1iwsl6j7-Libsystem-osx-10.11.6/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1226.10.1)
	/nix/store/4850ibf30qpr5nx81hc94r4npyqd76sz-libc++-5.0.2/lib/libc++.1.0.dylib (compatibility version 1.0.0, current version 1.0.0)
```

Which leads for example to a 320MB `clang` `bin` directory, but we still depend on the 60MB `clang-lib` derivation for other reasons. 

Also `binutils` seems do something similar: even the smallest executable in it is 6.5MB which suggests that they're probably statically linking in `libopcodes` and/or `libbfd`.

It seems like if we could switch clang, llvm, and binutils/cctools to use dynamic linking of executables, we'd lose over 50% of the closure size. I won't have time to try it out for a while but if any of you are interested in trying, it's probably just a flag to their respective build systems.
