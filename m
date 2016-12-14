From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.libunwind: fix install phase
Date: Wed, 14 Dec 2016 23:36:32 +0000
Message-ID: <21003.c267190965@nixpkgs.nixlore.dev>
In-Reply-To: <21003@nixpkgs.nixlore.dev>
References: <21003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21003#issuecomment-267190965
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure why, but this seems to break ruby on darwin

```
...
compiling enc/trans/newline.c
compiling random.c
compiling process.c
linking miniruby
Undefined symbols for architecture x86_64:
  "__ULx86_64_get_proc_name", referenced from:
      _backtrace in vm_dump.o
  "__ULx86_64_get_reg", referenced from:
      _backtrace in vm_dump.o
  "__ULx86_64_init_local", referenced from:
      _backtrace in vm_dump.o
  "__ULx86_64_set_reg", referenced from:
      _backtrace in vm_dump.o
  "__ULx86_64_step", referenced from:
      _backtrace in vm_dump.o
  "__Ux86_64_getcontext", referenced from:
      _backtrace in vm_dump.o
ld: symbol(s) not found for architecture x86_64
clang-3.7: error: linker command failed with exit code 1 (use -v to see invocation)
make: *** [Makefile:221: miniruby] Error 1
builder for ‘/nix/store/rrpqijj4sag9x7wfh2nzqvrpppnrcdzd-ruby-2.3.3.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/6wavjrj1z2n5flwzi92f9d7pf2y1m3al-ruby-2.3.3.drv’: 1 dependencies couldn't be built
building path(s) ‘/nix/store/xnqah1y7qfl7lbihrhsd1z55jp90rpkd-vimplugin-fzf-0.15.9’
```
